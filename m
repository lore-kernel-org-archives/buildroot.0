Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAFE606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=knVYpTqb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1899608D9;
	Tue, 22 Dec 2026 15:58:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UO92XcYl2rTT; Tue, 22 Dec 2026 15:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99C88605DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797955081;
	b=RAB48zGw0J6R9hpgLaQ4nh43b+NL/mIKX/HenOWaXBuhWPF3LhpIUMuSRHpxy6K8G9td
	 mU35Q/2QChN1N73duyx+SjgN+z1BLjIftKGE12OFVz3uewTlVDxzbfVAfHdY7WaoIkq4I
	 AS3rmL77pL4EEif13AxGk4ckrusAScNXCdtlR0SZd3+TMB4ZKqyZX4+w1fszHMRemnGBQ
	 Jwd9xGvhYocyTgxUU/+dBamoJ7LaLHG2epS+u5YA7I/ycLtm0Z46uE+xcXGcYdze83tCv
	 61Zm7fZvnHi09WlX3iae/HY63flK3SLeRW0/diuteqrWy3bdeQY87FogWg+eoAVo9Ng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Obsv5jgy6G/bXk9JsNR4iBRh3KGK5rCFwTZBRA+5kYU=;
	b=XKw8rc+j4z/5d9ZCDBh2RYJ8PuhkaeQufKYQCvnHxbhYX8GC4PXRSOgXZ7zfP7NMgSLP
	 bmBtNvnIQplzWItn+zmRD7lnP/YeKnvJDl4bRjiwx6PLN/TBABeADSi6D2V2D25ukqY5z
	 mDfHYDlyBbYl4hMir6niq4R5RRLuZ4DCKl74kIG6HF3n5Q2C5sP5DyYL9imHg5LJ1fluD
	 howEyWhWOebLoO2Iwc/zHSXf3xdv9kZXPFqU3N0lMr1xGPG7cwQw3cEPRb7OcDztwWinv
	 lRvW3C20SsFiSm3M50nomHI2vSrXzwVOy22Qw+DwxPv/iOahE9gXcC5fn0AmsYJkQuA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797955081;
	bh=Obsv5jgy6G/bXk9JsNR4iBRh3KGK5rCFwTZBRA+5kYU=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=knVYpTqbhMy53Grcyfu6M6S9bcz0yNgeCcZu0pyBiDdfdfslh9mn/9LjmwVpihGNS
	 b7KzDPMXoUzqUq+ymgB0c2YxJVthS9DpAaNMZCYGyJrlh82eXI8Yf9D2Z3XTrzhf6H
	 rwNYOpBwMfC/sgAQ1jU4E+XRFARNiY3AJqoiI+g9w2aPQ1CgiZqGTb7hBBe2vrH5He
	 5bWSsI1q8Mwo4enDZEikpa8m6lCTv6qCwlC8Q+EkBBupVRNvwwX04bmwLzo0rIZpgo
	 wZ+VJ8r2GygWxDCUWHNH+tBEUVGS1bWusqlKTkdOI+WsIXcDeFoAYYlIpHNu91A+Ep
	 CcddtIVZ1o3cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 99C88605DA;
	Tue, 22 Dec 2026 15:58:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 35228F3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 15:58:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1958D402BE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 15:58:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uv1ETpb7pQFR for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 15:57:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A0DFD402B8
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=titouan.christophe@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A0DFD402B8
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 15:57:57 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdc862b885so10023725e9.2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 07:57:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797955076; x=1798559876;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U1Wtrjd9vEYxuW+u/YkDDus4xhJgUD8+a6/3rwhO7OE=;
 b=XOqijTZkAwpBiQ9ff1+2CSYTiz7KzfudCZGysaaFEAWX/kugt0Mt6g1fjon9oI5rlx
 T2Ckttws2VLfqq3IZhC4sfEmzStRqnPu+RcYe1zApQM3JA3oG/Q6oqNTAlHb++kaJF0v
 NxiNi/xlJ43/F3Bu4UUtO94q8Rl7KMt/NdFBTMjcaxzt5lG2Dlf0tHymgiq7pgfawVo4
 sB45POI2fCIMAhzhOnoKYGPe640Ksl7MevDHtUE92cmCk+uHqp7b2DqyIzOUjv4dS1ZN
 NifoW5PFq+9Z7LDPSGEc6c7lYBjko6TpakACLR+dUiV8yxycprnUWV7qzgVxvXTyjt5u
 UGNQ==
X-Gm-Message-State: AB4q+uExILucGioGb9uCuuFsm3wbTsVWFP76t6lv1K+eeF0CAjmy+oSO
 SVOamcIGaf7C3kGw0phRqc2WprurSR/pt6hz6uadzQn6zoAQlxFt3rdRX3osJyquhDlyJ8rVOCL
 TYRI9
X-Gm-Gg: AZFdTZeudmZHJfKkhKBki/xsYW7FIkUFyRbfNCL7MuQmRJ5/jZ0y6LqGjMRLAmxPYhv
 5BJ8fQTrY+bsdXdfWwy8DKuIeKdnPBGJpiVyt+5dJS7Djf3EQPxfFo0ZI8cwSzuy/R8A+WthL4X
 rD3wzSj33CJ8cBlttvA9sJxq5ProwuybooUe6+LbU+x0ohimLnfozq/sIRy0dcdbqY9eczlfUFO
 fzuVqZiSChJ7Tw3G7a8FCo7hOlQ98Ev7z057XSY1dMhAuvDV/vfxj/IVOTdGbxUG4rvUEr4eg6C
 bFyLRwIUBb36oMrnVhugzZJ3wOAR+vXWOLwIL8A/SXCjUaXgDV5ov0hE/fRNX081czPb2IPW8GP
 XlSTQ+b294k3OErS/d6lA148RyIFjKjZ6EZX5ZTMiLAnZMFSw/Hxrx2PuZdBX1Ew1MOBOtIOZ9i
 ss4m0TLS1oHNd/ZsvaVva46uFcjrixW7cQZJESHOTzunC3S949fCydz41E0nYfGYNDsx8qXENJX
 fcGBWEFmfeXwDfTgobf5FfFg3Rx7GQ95xKRqm6EUXkgjiL3DlA+MVepNYpJO8A+qWd+VM8//+Rd
 3HfviaOjDKeZ0zaNx87g3w7uC+bEvd0uRLG7PMMPlerhgV4XGkUZUyZxDge5zBk=
X-Received: by 2002:adf:e003:0:10b0:4ef:dfb5:d63e with SMTP id
 ffacd0b85a97d-4effe8ba4b1mr3488500f8f.15.1797955075670; 
 Tue, 22 Dec 2026 07:57:55 -0800 (PST)
Received: from dragon.home ([2a02:a03f:63ab:dc01:1291:d1ff:fe92:3b5a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1392ffdd5sm2253223f8f.51.2026.12.22.07.57.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 07:57:55 -0800 (PST)
To: buildroot@buildroot.org
Cc: Marcin Bis <marcin@bis.org.pl>, thomas.perale@mind.be,
 raphael.melotte@mind.be, Titouan Christophe <titouan.christophe@mind.be>
Date: Tue, 22 Dec 2026 16:57:40 +0100
Message-ID: <20261222155740.740450-1-titouan.christophe@mind.be>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH for 2025.02.x] package/bluez5_utils: add patch
 for CVE-2026-105460
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Titouan Christophe via buildroot <buildroot@buildroot.org>
Reply-To: Titouan Christophe <titouan.christophe@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes the following vulnerability:
CVE-2026-105460: An out-of-bounds read vulnerability exists in the btmon
                 Bluetooth monitor tool when processing crafted HCI Return
                 Link Keys events.

(alternative to commit ea505a0322263cd73ac78399d2b71ac304caebc2)
Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>
---
 ...tor-validate-return-link-keys-length.patch | 49 +++++++++++++++++++
 package/bluez5_utils/bluez5_utils.mk          |  3 ++
 2 files changed, 52 insertions(+)
 create mode 100644 package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch

diff --git a/package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch b/package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch
new file mode 100644
index 0000000000..4d5514c48b
--- /dev/null
+++ b/package/bluez5_utils/0005-monitor-validate-return-link-keys-length.patch
@@ -0,0 +1,49 @@
+From 6475b75e7e0e4f62b032e743df11a6f76836d564 Mon Sep 17 00:00:00 2001
+From: Capsize Security <contact@capsize.online>
+Date: Mon, 26 Oct 2026 21:28:21 -0600
+Subject: monitor: validate Return Link Keys length before parsing
+
+return_link_keys_evt() loops i < evt->num_keys dereferencing
+keys + i*22 while the dispatcher only enforces plen >= 1.  A crafted
+btsnoop capture (evt 0x15, plen=3, num_keys=85) overflows the on-stack
+packet buffer (ASan stack-buffer-overflow in print_hexdump via
+print_link_key).
+
+Reject payloads shorter than 1 + num_keys*22 bytes with the file's
+existing too-short-packet idiom.  No integer-overflow hazard: uint8
+promotes to int, max 1+255*22=5611.
+
+Verified: pristine HEAD btmon + crafted capture -> ASan
+stack-buffer-overflow; patched btmon -> 'too short packet', exit 0,
+ASan-clean.  Boundary matrix (valid 1-key, zero keys, exact-fit 2-key,
+short-by-one, num_keys=255) all exit 0 ASan-clean.  make check passes
+on the scratch build.
+
+Fixes: 7d103ce15295 ("monitor: Add support for decoding the return link keys event")
+Assisted-by: Muse-Code:muse-spark
+---
+CVE: CVE-2026-105460
+Upstream: https://git.kernel.org/pub/scm/bluetooth/bluez.git/commit/?id=6475b75e7e0e4f62b032e743df11a6f76836d564
+Signed-off-by: Titouan Christophe <titouan.christophe@mind.be>
+---
+ monitor/packet.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/monitor/packet.c b/monitor/packet.c
+index e2f0073e5..8a0e49ff4 100644
+--- a/monitor/packet.c
++++ b/monitor/packet.c
+@@ -12224,6 +12224,11 @@ static void return_link_keys_evt(struct timeval *tv, uint16_t index,
+
+ 	print_field("Num keys: %d", evt->num_keys);
+
++	if (size < 1u + (unsigned int) evt->num_keys * 22u) {
++		print_text(COLOR_ERROR, "too short packet");
++		return;
++	}
++
+ 	for (i = 0; i < evt->num_keys; i++) {
+ 		print_bdaddr(evt->keys + (i * 22));
+ 		print_link_key(evt->keys + (i * 22) + 6);
+--
+cgit 1.3.1-korg
diff --git a/package/bluez5_utils/bluez5_utils.mk b/package/bluez5_utils/bluez5_utils.mk
index e3b47e1e80..53b5410516 100644
--- a/package/bluez5_utils/bluez5_utils.mk
+++ b/package/bluez5_utils/bluez5_utils.mk
@@ -17,6 +17,9 @@ BLUEZ5_UTILS_CPE_ID_PRODUCT = bluez
 # modifies Makefile.am
 BLUEZ5_UTILS_AUTORECONF = YES
 
+# 0005-monitor-validate-return-link-keys-length.patch
+BLUEZ5_UTILS_IGNORE_CVES += CVE-2026-105460
+
 BLUEZ5_UTILS_DEPENDENCIES = \
 	$(if $(BR2_PACKAGE_BLUEZ5_UTILS_HEADERS),bluez5_utils-headers) \
 	dbus \
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
