import { useState } from "react";
import { api } from "./api";
import { payWithCard } from "./cardSheet";
import { showBanner } from "./banner";
import { goTo } from "./navigation";

type Booking = { roomId: string; slot: string; priceCents: number };

export function useRoomBooking(booking: Booking, creditCents: number) {
  const [busy, setBusy] = useState(false);

  const payAndBook = async () => {
    setBusy(true);
    try {
      const { sheetSecret } = await api.post("/credit/top-ups", {
        cents: booking.priceCents,
      });
      const result = await payWithCard(sheetSecret);
      if (result.cancelled) return;
      bookRoom();
    } finally {
      setBusy(false);
    }
  };

  const bookRoom = async () => {
    try {
      await api.post("/bookings", { roomId: booking.roomId, slot: booking.slot });
      goTo("BookingDone");
    } catch {
      showBanner("Not enough credit", "Add credit to book this room.");
    }
  };

  const onConfirm = (useCard: boolean) => {
    if (useCard) return payAndBook();
    if (creditCents >= booking.priceCents) return bookRoom();
    showBanner("Not enough credit", "Add credit to book this room.");
  };

  return { onConfirm, busy };
}
