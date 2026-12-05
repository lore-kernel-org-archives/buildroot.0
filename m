Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04241606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cmiTXWVR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D37006063E;
	Sat,  5 Dec 2026 14:03:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aUEfwvz2j7VS; Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6A7760642
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479404;
	b=GSHW4vSqf5mlhFqgHgXbp1RhOmuFRhJQ1u9GDCaL+YqNPeETZHVePdYO5hVqU16VlF7J
	 Jx9d1qUL4TyS1WR8n9hjtwm4iXQu7r662s4phurbM3UfiqwoaBtQzdI8af/D2rnxlXq+x
	 n12mXg2cjDOOeo5DfRVgc6enpGeSzb98bFBvf3yW2eBsTjCOteqk60wRMeQLRk62WRDzA
	 hHCvlBhk2d05wIHlazlr7JZUG8XpP9RO/PuqTWBzJWsRu4RH+0gLS46cWwq00dVqM9BZa
	 Syh3CTFkvhTlFdE0i9HkexjY67S1fdV2S6MvvUxSim6cQOYLwXugmxGQub3cciieATQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yhHKawa4I1/7zScK+HUQMRpV7UTFC6JTVGw5HbBP8II=;
	b=Zfd5IHSMmVI+mu8JvFcHepqtf+vxwKhTClaqhzaJajU+RgnXpLPsseOr+MbEn3sp40x5
	 p29xKtpx1ZNX/OD5myB7GZQnTCRfY/w93dFddyHAq3/fE7IZf641nGy4ktsOZFvkXE0NC
	 TxmVqtV1Zq41eeAoleeO2WalG8lrF8ocFcqXEPfWNAQLCfoQwWR2pWBPutuJcjpkMetL6
	 fFEkwfAaUHcnlnwF84DzYX1HDza5Vcv9GjZbKzp09k/V7Zqi/8CsYe72ToQnfez1LorET
	 3PMrIq8QZn8q2463utxZWCuFpbgg/6FjdRcolp5Ilz47Kw1YEKbwEUwRoYJxhN56lPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479404;
	bh=yhHKawa4I1/7zScK+HUQMRpV7UTFC6JTVGw5HbBP8II=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cmiTXWVRKwMYozvcjWHJObM2ut0yvME3FJB87bGuGeRuux6oFXYY/EcR/uFFCRLvJ
	 LYbTRSflUPNogY9nyCrUCaxqdK1S3TULE4qBq6E1aMi78urrnGtC47VjOE0xXjCTFy
	 nNTA/MFu/KJHC0K352e5q2d+D2fVRVxN36Hp11ico0PuN3/s1YJAp++0k5tobhC7uD
	 fLbulkZKESlsFoROK7IN9iqAjuWC3OCOAtM1KkSNDImX8AEgLL6CivZx6i8TiJK2RT
	 MwitNlPkCaA1IQqOX+XSECDphl5Ap+qeitASxPmerjoqkUsGf8meH1KN7ol1mqatmT
	 8JYr0HtEmoSpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6A7760642;
	Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0640B2A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D0566810BF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P4QTuHHgRr93 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9EB19810B3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=209.85.128.41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.128.41;
 helo=mail-wm1-f41.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9EB19810B3
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:21 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so16106215e9.1
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479399; x=1797084199;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Gqbff41Uo8A3a3GVM3YKP/wihb6CqZDmIQ4nbWt77c=;
 b=aF3fCuvOLvYLjp1MBaKgLo7N523JDZoNXG0CvoRVEgMvx3+DEzvwXv70MGeQ7JH1g8
 IpZ0tGdoLPAVYRy281qsHCsMxkdxZbwbgjxIVBK1FAnp96iEEiEl5+b6TCXJM4Qt87sI
 FIJaX7b/gfJvIK06YxxoUSZqV1NayV6Z2IjJdmE8dTJ1wquuir+PiE6Ti/ofTQFg2an5
 c7Md89D/h7kEBL31ONUOWmvqkC+r9JZvl+9/JFLVSmwgo4j1ZxBsbB7Vsy/kEqLINiQu
 JPHWXBco1lab3rvk8ERQqG8mUtXr2dV2LlZNSRvhyf5v4fQ0lVc9Ggf3uZowLcBjwB9J
 ty7Q==
X-Gm-Message-State: APuU4Z+Ja1uM72mvQHBe2NqxD3QwDiQPs1nfDCCsqmx2PPhZwJEWYw3G
 O7ojLNiqXjr1TtFLHLiLU/xLrTTQergRKQLCSQ1e6V3KbYoP9NYxBPestMnqH9Wx6zqaag==
X-Gm-Gg: AZFdTZdpZFcKluQuM3jxOiRqs4UrZdsQDeNNQz62FM3incFxj8YXAueNoA0oP83R7Gd
 wl2MvQfrfPDVyGysVvmprXHKnOlx7kVGeJBiK+d3uwxdycyFitAqf9J0RHA7hNfxTKOc3GzJGl9
 R3PSC6bXOFb5lVlLNTTQUhWDQqDI+ITpflYHtrBdMaWk37/cz7MxzMLcl0Op66F/WzcCrbeVFQn
 3y4t25+A2ZV7VAkKfGZ7gxhzswOqFWppAQFuftmwFZ2S/8C+C2DS3i7tUwyj9iwlWyyHDimSDkj
 nqxClZILXSRODev5nxYTEGNzwzOZb7yBdzbkKyKwcFWrOwhaUXVDWJR/eJ5etm0GqKyjeYAuoL5
 1+36mNklHfzQlVOVoT6Ckj00SsRo7PK5UT9WhMWoEoJ/hC3iyDjbiNt3qjRzImyecOS0l7R1MBn
 B752AtoeZegrgPHdGDQU1Xpq1uNna4Xk+No6N04D0KADFzR/LcGxmmsAWsmo+J0KD+yc1ZDOYp3
 6JpsxFfZZzniptmJxU7DQJKEosWMRYSxAIoHhJnCkXJwmB5zZKQNhdy2q87kYLZv0HU3Jb+WZ3D
 wmBiKqfmgji9jSmwM28tcnmy4xJbfI+6jbJKgieF9iafdd9zb1ltsKpOa9THZX057le8fxC9rSn
 wo5pyIwUcdzDhWAsh7GwuNRLVZb8pBljY1phVfgHFcEeCGYY5MYPgznGXASNg1CXb
X-Received: by 2002:a05:600c:3107:b0:4bb:f682:5ca9 with SMTP id
 5b1f17b1804b1-4bbf6825cd3mr3793795e9.26.1796479399432; 
 Sat, 05 Dec 2026 06:03:19 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:19 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:01 +0100
Message-ID: <20261205140310.2400263-3-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 03/11] package/fluent-bit: bump to version
 5.2.0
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

Release announcement:
https://fluentbit.io/announcements/v5.2.0/

Drop the Ripser compatibility patch, which is included upstream.

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 ...-initialize-temporary-diameter-entry.patch | 31 -------------------
 package/fluent-bit/fluent-bit.hash            |  2 +-
 package/fluent-bit/fluent-bit.mk              |  2 +-
 3 files changed, 2 insertions(+), 33 deletions(-)
 delete mode 100644 package/fluent-bit/0001-lib-ripser-initialize-temporary-diameter-entry.patch

diff --git a/package/fluent-bit/0001-lib-ripser-initialize-temporary-diameter-entry.patch b/package/fluent-bit/0001-lib-ripser-initialize-temporary-diameter-entry.patch
deleted file mode 100644
index 1514779f550..00000000000
--- a/package/fluent-bit/0001-lib-ripser-initialize-temporary-diameter-entry.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 83086bf5092d76c2fffbcd7f0cb671083bf0a3c3 Mon Sep 17 00:00:00 2001
-From: Aaron Mestdagh <aaron.mestdagh@barco.com>
-Date: Thu, 8 Oct 2026 11:52:22 +0200
-Subject: [PATCH] lib: ripser: initialize temporary diameter entry
-
-GCC 6 does not accept implicit default construction of diameter_entry_t.
-The temporary is assigned before use, so initialize it with Ripser's existing
-invalid-index sentinel.
-
-Upstream: https://github.com/fluent/fluent-bit/commit/56df8d278c927b2e7b81d28d7c08128fd7ded167
-Signed-off-by: Aaron Mestdagh <aaron.mestdagh@barco.com>
-Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
----
- lib/ripser-1.2.1/ripser.cpp | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/lib/ripser-1.2.1/ripser.cpp b/lib/ripser-1.2.1/ripser.cpp
-index 6bddf7271..b9ccc89d6 100644
---- a/lib/ripser-1.2.1/ripser.cpp
-+++ b/lib/ripser-1.2.1/ripser.cpp
-@@ -183,6 +183,7 @@ value_t get_diameter(const index_diameter_t& i) { return i.second; }
- 
- struct diameter_entry_t : std::pair<value_t, entry_t> {
- 	using std::pair<value_t, entry_t>::pair;
-+	diameter_entry_t() : std::pair<value_t, entry_t>() {}
- 	diameter_entry_t(value_t _diameter, index_t _index, coefficient_t _coefficient)
- 	    : diameter_entry_t(_diameter, make_entry(_index, _coefficient)) {}
- 	diameter_entry_t(const diameter_index_t& _diameter_index, coefficient_t _coefficient)
--- 
-2.43.0
-
diff --git a/package/fluent-bit/fluent-bit.hash b/package/fluent-bit/fluent-bit.hash
index 7fb94d60b25..8ada8782560 100644
--- a/package/fluent-bit/fluent-bit.hash
+++ b/package/fluent-bit/fluent-bit.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  1971d86c7dc0f3e6b906890297635d6a3a84e5e7ad64d36521b74da202fda62f  fluent-bit-5.1.2.tar.gz
+sha256  7f1b92ed09e43c33d8c572bc1643ad0e797f129286468faf85ac56beed6cccad  fluent-bit-5.2.0.tar.gz
 sha256  0d542e0c8804e39aa7f37eb00da5a762149dc682d7829451287e11b938e94594  LICENSE
diff --git a/package/fluent-bit/fluent-bit.mk b/package/fluent-bit/fluent-bit.mk
index b53da90706f..6c64e5ea70b 100644
--- a/package/fluent-bit/fluent-bit.mk
+++ b/package/fluent-bit/fluent-bit.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FLUENT_BIT_VERSION = 5.1.2
+FLUENT_BIT_VERSION = 5.2.0
 FLUENT_BIT_SITE = $(call github,fluent,fluent-bit,v$(FLUENT_BIT_VERSION))
 FLUENT_BIT_LICENSE = Apache-2.0
 FLUENT_BIT_LICENSE_FILES = LICENSE
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
