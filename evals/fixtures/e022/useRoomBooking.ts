import { useState } from "react";
import { api } from "./api";
import { payWithCard } from "./cardSheet";
import { showBanner } from "./banner";
import { goTo } from "./navigation";

type Booking = { roomId: string; slot: string; price: number };

export function useRoomBooking(booking: Booking, credit: number) {
  const [busy, setBusy] = useState(false);

  const payAndBook = async () => {
    setBusy(true);
    try {
      const { sheetSecret } = await api.post("/credit/top-ups", {
        cents: Math.round(booking.price * 100),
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
    if (credit >= booking.price) return bookRoom();
    showBanner("Not enough credit", "Add credit to book this room.");
  };

  return { onConfirm, busy };
}
