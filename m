Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52C5606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WafuyNwT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=m6HPoMhK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A022B6FB43;
	Wed,  9 Dec 2026 18:48:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NIfpOPksHIar; Wed,  9 Dec 2026 18:47:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BEEE86FA14
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842058;
	b=JvjCLtdI/BcIwOTz8ZKViVLJP8szWQqG2eCMCHbJ6h4hraIUr3ftFZBkgZrast8L+Xjz
	 uHpchFXj+pwwntQpdfZQB4UWKT4kJoyQ+Lh84Fcq271ylckNHAufnlgAXEXUlzLsoDYnR
	 /pP3I+om28Ts7OxGFkqvZAOZ9pabolBy835ew7n9uoRtgjCqf2F8cYMBpSHGZz+5YiYs2
	 yiFhirfIkWfTmxXOchpmbylqUH9qU3f9g/kiELcrs06mIIkcfggvqMYz3lzPqlASCKvIO
	 A4PSWxkvw8EjB9oB1VgtwZwNFXMkHiyQ46M5FbdCzvFo6p+wId3xZBJrZdbwKflTHvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=O8uKr08/+Svp1K4q5fhjs9IbBQsQBllL0TYrpadCZRk=;
	b=gopEgIh1QUi3rLy3oMeLhYUFHC6gEcwIpfsNGMUdNWzPM/IyGK5Y+UyBfoY1DVx8WkRh
	 mQRmO1rQIVJty5YlM2gQBhj6SL1ym1luac1Fw1M11RVvsLRht+Y9U1+cxiY9LYBmx8RCE
	 MW+dBxJZ64QLgZHz64sKME2a7qwDUslKxmXVvE14SF75tZyfTsJhlNwuLbjfQgoc+ahrC
	 o9U8OusKdTlrDtgQk+J4O3tW3ntXLlnmNcyYzO8lkkS9eGEAFI9XhWcV37a7NT96dGJvy
	 FNwsqI0zVRKq3yjk1ulPcvs+sUAt6Y2Oyp6flOjVIbVEK5KXmw1yg1DLMVCB0HVOVmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842057;
	bh=O8uKr08/+Svp1K4q5fhjs9IbBQsQBllL0TYrpadCZRk=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=WafuyNwTUGXfuf6FAVeNGOfcXFfTK3v6+hax20982jsLMQ8oQCvjpsIJrwn8czc89
	 s7yHeylrhWzDDYEKfUgyRRcv32Gc1m941GXVdKpHOoXP2z9x2WahqSWNzhBrQZwRwA
	 ph36ZrqSlxwDpfX9FwvabuitB7Aq3Lyh41ebTYGy68OCxaPXL5er7q3RgaBpM9SiC5
	 Xm+PZH6ACB3epfCtCvJ8TlAQx0S0EpCvCGo3wTnUarlOcdt9cW5EpDNZl7PTLeZY1I
	 euJOXZjhFbi2hwqInt3kmk72v1i0Fo4tF96SVhFaCZ9SRAqnj3PMEwhkZ7W2dpPVfu
	 oz5bXNB7JPTkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BEEE86FA14;
	Wed,  9 Dec 2026 18:47:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F54D47A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4540E40167
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HNFIpyWBnceS for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:47:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1741340390
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=m6HPoMhK
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1741340390
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:47:28 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMhKxZK6z2DgZbMhKx8XhB; Wed, 09 Dec 2026 19:47:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842046; bh=xvm4ZV1LsVMg2fmsY8zTBHQqi3FRkchkPfYR3MPhttQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=m6HPoMhKm+xCI6plwy5KFP+zOtxZdEKNeR4rvx5IJBHhKJgNsnvPvCP0R591T55ZR
 Pri/jA5/iu6QiK7MTUDCJoMQsZwVDOHmKAxAoAkp/SuQqXwX5ENx2wcWBHGlPgug2b
 VR0BRdN6uJY2WY3GvZyHnTlvvKn0QHfFzy5OkNb4xk5J8rUPIg8npMVrClVivEagNG
 0d8xgu+5bpXTpMY0uMzo9k2AfNDE8JLcTJNnxIH/JhOtAhwO8Cd4A51BxdSN/oe448
 yFH6CMDKXqanGZKtiSodHfEZ9yitJH8NGS7B81uBuTRwz/cGRfFwhzTLIq4Lm8OYT+
 JrB1n8LQ9qb1A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Christian Stewart <christian@aperture.us>
Date: Wed,  9 Dec 2026 19:47:24 +0100
Message-ID: <20261209184726.16060-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAA/c3zdpOI5J7Q2oMLbV6DekboX/eNBX4ucNaG+J9T7jCZjh7qLBH8uJl44YVUOzdqTWnFthn9myHoNTX8erRd2gchHZkcKBUzNXORY0+RspHu336n5
 yukOzi6A9YwL2bJm/GUWa7hyinwNa5+xPra5o4AoSOlxirfmqU5u7eeaF9m4dzDsXVV2Kgffyqsn5nSCEKhj98D2+EV8U+AcAlM/oz8gz3NnLcYt/EV95mDA
 PhN0jHtx6iz9EhsCAmtprcUNUoGfRYvkNIkLZqP2PGsTgILHT+SZU3aXA/7Rr+rw/gNsFSovQnakyrfOVqiuUg==
Subject: [Buildroot] [PATCH 1/2] package/batman-adv: bump to version 2026.4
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 2025.4 compat layer selects the code path from the kernel
major/minor version only, so it breaks with stable kernels that got
backports:

- 6.12.114+ renamed net_device::netns_local to netns_immutable:
  error: 'struct net_device' has no member named 'netns_local'
- 6.1.159+ and 6.6.118+ got <linux/array_size.h>, so the compat
  header no longer includes <linux/kernel.h>:
  error: implicit declaration of function 'ARRAY_SIZE'

2026.4 handles both cases in compat-include/linux/netdevice.h and
compat-include/linux/array_size.h, and supports Linux 5.18 to 7.4.

The GPL-2.0 license file hash changed because the file now lists the
GPL-2.0-only/-or-later SPDX identifiers and the FSF URL instead of its
postal address.

Changelog:
https://git.open-mesh.org/batman-adv.git/tree/CHANGELOG.rst?h=v2026.4

Fixes:
https://autobuild.buildroot.org/results/a0f/a0f790196c6796fb7fd281b905bad840f801bcc4
https://autobuild.buildroot.org/results/3b1/3b12ab8b340ea7f699b0d68fd485551e69a0da1f

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/batman-adv/batman-adv.hash | 8 ++++----
 package/batman-adv/batman-adv.mk   | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/batman-adv/batman-adv.hash b/package/batman-adv/batman-adv.hash
index 947b75cb30..3690557629 100644
--- a/package/batman-adv/batman-adv.hash
+++ b/package/batman-adv/batman-adv.hash
@@ -1,8 +1,8 @@
-# From https://downloads.open-mesh.org/batman/stable/sources/batman-adv/batman-adv-2025.4.tar.gz.sha1
-sha1  ec1e431bda8bd6988e25a54ab18b5ff127fabded  batman-adv-2025.4.tar.gz
+# From https://downloads.open-mesh.org/batman/stable/sources/batman-adv/batman-adv-2026.4.tar.gz.sha1
+sha1  747dbecf976215602a716c878a8d5cbc1d4b7131  batman-adv-2026.4.tar.gz
 # locally computed
-sha256  62490a8f8b58c02e819216f3e963249984645d3e460156a043b73fc53e24f86d  batman-adv-2025.4.tar.gz
+sha256  022848e450e3ace29e7510eefc0f876e4f7c780bd52736ef2c80359e9e333a20  batman-adv-2026.4.tar.gz
 
 # Hash for license files
-sha256  cecbf53d1148e13256ac29f8b900655b7fc8dc12d59939a95bc2323ea1747025  LICENSES/preferred/GPL-2.0
+sha256  8780e78a1a737e127f25a65f6d95269bffd36158dc261114de7859b490bfc5aa  LICENSES/preferred/GPL-2.0
 sha256  323c587d0ccf10e376f8bf9a7f31fb4ca6078105194b42e0b1e0ee2bc9bde71f  LICENSES/preferred/MIT
diff --git a/package/batman-adv/batman-adv.mk b/package/batman-adv/batman-adv.mk
index 2ed090031d..e34a904a23 100644
--- a/package/batman-adv/batman-adv.mk
+++ b/package/batman-adv/batman-adv.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-BATMAN_ADV_VERSION = 2025.4
+BATMAN_ADV_VERSION = 2026.4
 BATMAN_ADV_SITE = https://downloads.open-mesh.org/batman/stable/sources/batman-adv
 BATMAN_ADV_LICENSE = GPL-2.0, MIT (batman_adv.h)
 BATMAN_ADV_LICENSE_FILES = LICENSES/preferred/GPL-2.0 LICENSES/preferred/MIT
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
