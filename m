Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75EC606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sl0nD4pr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JciXdOH/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 178EE40A0D;
	Sat,  5 Dec 2026 18:03:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RpL7xgmB1cvR; Sat,  5 Dec 2026 18:03:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0EFDA40A18
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493780;
	b=CodhIkDVAN3jK8yTfl17vNvZHRKZJU+aAnYatOjcKfgH9EBF3b6ELXQWt9lZAd9SnekK
	 ok97eWR87Y0exBLqO18lYsbWJYAWkExIhKIZGHWVim0c6Ft4p8ZORF1RKgwRfRsp6ktm/
	 8u73MhvHfK2a0hlrUSjBTf4WH6wBwmbfd7qhFcDM8qSZ0P5gMIPskPdr/6+54PD9MhxyA
	 s/TNy8/JqE/BQWBwrXV2Eu03FsPSXJ2agMDCxmVQs29amVK9ZWLfpOxKpN3CsGaS/K9om
	 rESnqA+MkmPkU2PitdnKCvR03BSQTIsm8rIQncLYeTNukALcEQ9JWWdIxzgtEN7Loig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493780;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bSyzUEe8uuBqxVuy5EA60SDEJAqgAatfFxk4e+Ed/Hs=;
	b=eqU/oGjCu1/iJHWERMEWjnVbocxLpYdLhXeeodAwJJpb2OS2RSLBSn+1BBJnmCzdKCxi
	 Q6evWBkpl6etwDuSRktH7lvtHq60YRjWKcK3XOcyQYhFf5Y/azrfwVpZY/14STtRu+GXN
	 N86/MX6sJ4aw52UY/urQyNDbyLah3hDvvrM3PwazjM2622v26WWwjZ0zOs5FUxWiiCL/r
	 ryIBb6ceadXDOYu3KjDfgfiZ5gii4WOZpm364wezTDsA/CEaO2tMvU2M+otIHp3m9ypOL
	 jAsYQYnV9fLXOWXYgoxMRR4gNofI1grdgQSGr2s9UQ18SqP7RA4qLRFwgkugDxkfS9Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493780;
	bh=bSyzUEe8uuBqxVuy5EA60SDEJAqgAatfFxk4e+Ed/Hs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sl0nD4pr3XTKO96Am1zKIGhpX6UHItRG0PlmIPQptb6jSUl5wUnSkxuqaLo1C/b3b
	 7wthq5wT2MqVCHUedNqAC9yV5ypHzP5UZkGvjyK8t3wZthQNtilXc7K5MbPCIwZrQy
	 TsoJzttupgz67isr+apD1Rw7vkdO1ENasgyy3/CJKceSMy+4q8uKqD9TQLa5oVW9d6
	 A2VRvtwxA05wq5e6Z4Ktsv92M74UKDmfw9wxDPZZzGyIE5SaD0HsmiHfo4kSVYuUXy
	 oeq5FrOGDF4wHLmC7CdiruxLFGK8r2b0JDyuDBnphqzHKHkceZI82y0GMnTnh62llZ
	 BMaXygbAXP30A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0EFDA40A18;
	Sat,  5 Dec 2026 18:03:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9499C1788
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 77CE78122D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dI8RwhgZTmXu for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BEB81814B3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JciXdOH/
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BEB81814B3
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:52 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5yxnSON; Sat, 05 Dec 2026 19:02:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493770; bh=JNKNodfFnaeUmCSJ27YQJci+4Koyx4QB77FSc+zO7Io=;
 h=From:To:Subject:Date:MIME-Version;
 b=JciXdOH/U6QM1e9oMD6liT/j8CJCyGRPGezft2QcPCdDHCPD2jVKtOPkQq80F3GBT
 ot2unLOogjoPss3vOqOQJ9ZO5sAoh99d350auC+NkSFWcmMGbDq1qLmswYGfpI8xsX
 EMWA2wN2i58Qp2FaSapI0XJOTAywrYgYSuVlo8O6NDG9BjRTV74TMtRkdnIkKeWyw/
 9LlEWwMwYUfc9GFJ6gxbgqRn3OltGS+rmgBG8/CqrXtAMMUXx9KUqMjChaZjiBdXfH
 VNUn9rPP9vjP9J6APNfdmfnCAB4mKH+7/75v9I0ANhKpqvSE88p4nLQsIeobjI+Dg5
 PWi3m5WAvl/Zg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat,  5 Dec 2026 19:02:42 +0100
Message-ID: <20261205180247.13158-7-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNK0LgPdNjgrsruvLFBUV3CPROAvnh6xs4DRZQzUDEHt2yQ0V9cow58rvreBPcL98VfG0VPwcyaVzfzSyPBYXDumTKNum6vIZRPw9iwJgVG/FW8MXhLE
 oCMZlIsaI7o+um6PdeKoS+er2AvRLvzvk8H0Y+6f3GIZrmP/WcF8vVsfEUm0XkQH++uKxeyPnTJCwBfCk0zz9PPIqHVnRr9iXilMEdgTSKKPijbwq08g0/+x
 VDl+9tQUJrDDnIoJTfrQWjBuAGSBT/TEM8BzoT7UXpQ=
Subject: [Buildroot] [PATCH 7/9] package/tpm2-tss: prefer mbedtls over
 openssl when enabled
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Config.in selects BR2_PACKAGE_OPENSSL and forces libopenssl only if
BR2_PACKAGE_MBEDTLS is not enabled, but tpm2-tss.mk picks the OpenSSL
backend whenever BR2_PACKAGE_OPENSSL is enabled. So with both mbedtls
and LibreSSL enabled tpm2-tss is built against LibreSSL and fails:

src/tss2-esys/esys_crypto_ossl.c:566:26: error: implicit declaration of function 'RAND_OpenSSL'; did you mean 'UI_OpenSSL'? [-Wimplicit-function-declaration]

Use the mbedtls backend when mbedtls is enabled, as Config.in expects.

Fixes:
https://autobuild.buildroot.org/results/25c/25ccfe3c614851d4b11b7f0a4b6f8c4e87bc62a2/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/tpm2-tss/tpm2-tss.mk | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/package/tpm2-tss/tpm2-tss.mk b/package/tpm2-tss/tpm2-tss.mk
index 9bb3b9d677..2269fce6d9 100644
--- a/package/tpm2-tss/tpm2-tss.mk
+++ b/package/tpm2-tss/tpm2-tss.mk
@@ -28,12 +28,14 @@ TPM2_TSS_CONF_OPTS = \
 	--disable-doxygen-doc \
 	--disable-defaultflags
 
-ifeq ($(BR2_PACKAGE_OPENSSL),y)
-TPM2_TSS_DEPENDENCIES += openssl
-TPM2_TSS_CONF_OPTS += --with-crypto=ossl
-else ifeq ($(BR2_PACKAGE_MBEDTLS),y)
+# Config.in only forces libopenssl when mbedtls is not enabled, so
+# prefer mbedtls to avoid building against LibreSSL.
+ifeq ($(BR2_PACKAGE_MBEDTLS),y)
 TPM2_TSS_DEPENDENCIES += mbedtls
 TPM2_TSS_CONF_OPTS += --with-crypto=mbed
+else
+TPM2_TSS_DEPENDENCIES += openssl
+TPM2_TSS_CONF_OPTS += --with-crypto=ossl
 endif
 
 # uses C99 code but forgets to pass -std=c99 when --disable-defaultflags is used
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
