package divelog.phone


class PhonePulseReceiver(private val screen: DiveScreen) : MessageClient.OnMessageReceivedListener {

    private val samples = mutableListOf<Int>()

    override fun onMessageReceived(event: MessageEvent) {
        if (event.path != "/pulse") return
        val pulse = event.data.firstOrNull()?.toInt() ?: return
        samples.add(pulse)
        screen.showPulse(pulse)
        screen.showAverage(samples.average().toInt())
    }
}

interface DiveScreen {
    fun showPulse(value: Int)
    fun showAverage(value: Int)
}
