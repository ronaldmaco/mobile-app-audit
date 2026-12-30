package divelog.watch

import android.app.Activity
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.Bundle
import android.widget.TextView
import kotlin.math.roundToInt

class WatchDepthActivity : Activity(), SensorEventListener {

    private lateinit var pulseText: TextView
    private lateinit var messages: MessageClient
    private var phoneNodeId: String? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_depth)
        pulseText = findViewById(R.id.pulse)
        messages = Wearable.getMessageClient(this)
        Wearable.getNodeClient(this).connectedNodes.addOnSuccessListener { nodes ->
            phoneNodeId = nodes.firstOrNull()?.id
        }
        val sensors = getSystemService(SENSOR_SERVICE) as SensorManager
        sensors.registerListener(this, sensors.getDefaultSensor(Sensor.TYPE_HEART_RATE), SensorManager.SENSOR_DELAY_NORMAL)
    }

    override fun onSensorChanged(event: SensorEvent) {
        val pulse = event.values[0].roundToInt()
        pulseText.text = getString(R.string.pulse_value, pulse)
        phoneNodeId?.let { messages.sendMessage(it, "/pulse", byteArrayOf(pulse.toByte())) }
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit
}
