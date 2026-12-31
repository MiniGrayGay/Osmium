package com.osmium.osmium_mobile

import android.content.Intent
import android.net.Uri
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Test

class DeepLinkPolicyTest {
    @Test
    fun acceptsLoginTicketAndExistingLinks() {
        val login = Intent(Intent.ACTION_VIEW, Uri.parse("osmium://login?ticket=one-time&state=state"))
        assertEquals(login.data.toString(), DeepLinkPolicy.extract(login))
        val qr = Intent(Intent.ACTION_VIEW, Uri.parse("osmium://qr-login?v=1&qid=q"))
        assertEquals(qr.data.toString(), DeepLinkPolicy.extract(qr))
    }

    @Test
    fun rejectsCredentialParameters() {
        val intent = Intent(
            Intent.ACTION_VIEW,
            Uri.parse("osmium://login?ticket=one-time&two_fa_token=secret"),
        )
        assertNull(DeepLinkPolicy.extract(intent))
    }
}
