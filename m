Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F941606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 16:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g5h1S7++;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNfeY62d
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 702A1605A9;
	Sun, 29 Nov 2026 16:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2emnMNhHp3n; Sun, 29 Nov 2026 16:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7224D605FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795968628;
	b=OIZ40rAzV84A5vtyQAo4/KA6wNN/anpjKBk/DqG1V5V2v8WwTnV6G5WozNmjicosR+tg
	 Bz9gap57yH8cg5k7JtYXE+YrGWjHLA9wZHoloAML/wrejNyQ4a5pSoWQkGZII0F5mJM0R
	 hnClSSsV94TrowsNhOgWGhoFJ7er1jbGkU7Yn2SHQRdbazyVX7tfBDyGEanrXG8y23jDN
	 lxroTOMW54XV4oHoeLmacT3b/1rus66248MVnGiioCKotRy8aRVn+xmqtefzQJsR85fDZ
	 UeVlv6LykPYZ0YsDcJVPaWPz0TO/w1XSo6Pb1QB0YWTVktKwgMj3xmZAvAP3sFhNShg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795968628;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=06OWhX5Uf4WAy6LsFlO8+DLL0sKEDxyuKqmV2O4JRHk=;
	b=WaU4tpycuNHPIyeffy35gPzUEWdCgj0nfU6MbTs1DHCF9Frwvxi2DON1CLT3t7FBm7uR
	 +D14EDma1lB57+RwewHQvoYxSvbRiEFeDL5T+zQRjRnzrkhAa0BRDcVbY/Op5uvTojdus
	 EmeKDOg8m+e75uL6H/we7QiXgyfp0rqazWFTa3boa/0shuOrQtATAps/VqsM3T+XRZMgn
	 HBVzIE2xjXgoiIwmRT2+p2oV+lnrE9jcJd+AGn4jItUvZjDBtxTUFrBSxezbb2ode+SV7
	 d/NycA8ksDd6/ZNph4kImQ1Vwpg2vvs/OjCZqbGcqgu3oBbqRq003q1qM0zDf9Fmp1g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795968628;
	bh=06OWhX5Uf4WAy6LsFlO8+DLL0sKEDxyuKqmV2O4JRHk=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=g5h1S7++M+N5z3fG9mpVfiGt7LoEsEeMT83I5kMvaiQcsdwHL1VSfSfT4fCw8dy44
	 8cfmkha3jZkQggrFTQozn7r+4GcCytm4aG7sAz9jo9Mm5qpJc2oiQzxvRnUS5+Ai8C
	 BF/KODufu8wDqzeO6/J7rVhyfEB5RfWODIOUiE7yBXYI0cpFAbzZbq9ljETiqsDDSU
	 RjZJ4TVtUO93zsJtp/sD3mHiui8XWqPdWlILZ8G1UqMLBtYBukrRw7yGMW/eju7Bit
	 TvczHuzpQ3kI0SuBzU/QoARwxMQ9lgHiNnL5eTA/jd1pRT3GDRKtCMwGfGlOLMNGsa
	 FrAV01B5qXETw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7224D605FF;
	Sun, 29 Nov 2026 16:10:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49E5FD1
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:10:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3BC2F4054F
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:10:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gAhI8Fmn0Bcc for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 16:10:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EC9BF4054E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=shirokovalexs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mNfeY62d
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EC9BF4054E
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 16:10:25 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso96411345e9.1
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 08:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795968623; x=1796573423; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YJzZj8B/2wDZ60SXh17tQl5kh814r1e1IgRXo4FzVR4=;
 b=mNfeY62diEHLCd6T/gnLVreozD3EmJsyqn0zLm1B3O/YdC/m3QisPpqVIkSv0Sbwwn
 0X/LY8eLCqDabzpNIBS5p9FpruVddTt77lyUkIG78ZfyyHRMvyrtnalf79mAxP7dKzRD
 jEO72QJcnv15nqyQoLiUllTSfTAa88d1WAviac5rFacwOVmwh/87v2175TNy5U4wVMQO
 5rrN5tpZFcVCIppsEGU4nD9kqdjEP7uVmucaT1o05T9ApqCWzz7HGLmfePaVe43/qQRS
 UmMQL5x6AJ4MPW91scFM8q4FkjwQiUo5s9fHghLJXn21h3vQPdfFICpiEQ61nQMHh10b
 quOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795968623; x=1796573423;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YJzZj8B/2wDZ60SXh17tQl5kh814r1e1IgRXo4FzVR4=;
 b=sm7by003DlSjxlL5WKxBDnfTXchL7+M52tHI+eCNRGsL7VjM6w1eQixDD/+1e89qAN
 4STZSOJNNI+CVOyWNThfrrEAuDWxl28obJUFPJA+hBnaMkYbVOekc8AuwI76PNMViRn/
 S7jA2qehB7sG7IiiBcAiBFmLh5wvc5R3uxnPtUWy0cwc9mtlEwtGIL8d7mVDlUXdbEB0
 1dvI9UVhfSaoOJud3xhfc91PkYnwCYj+eoVFKnOfWzhhfCYk2My0pV0ELhNL4VvDHGIe
 Zo0io2TTGM2UDGfFQlvqurV36cXF67hobH0A2OJDwdJDW+69XrLkOB19MujKzS+u7vRm
 VuOQ==
X-Gm-Message-State: APuU4Z+uoJDN2UU1XAUtQQ0EbvP1HZhjf0mMnTw9+GfBAP2MVPo0yKcb
 O8PoMbUdXVWijUYqXxXLDGDMi6i17504Gly453jZj4WVMJE53wK8z5bHUNQv
X-Gm-Gg: AZFdTZd1uo6LPYXiicESY2y/tY9jD4wR3jiOG3v9VsAIjHdEH/z9uklx5352aFkb/r1
 h7W35h9LvTtEvlqXAaDGVQeby4guGWm+FIeU5lvMO2hfbat/GpMXe+GFLj/0jvCpgiwT3/h3wBI
 IL6m/F1eUTTYenhIXWJpGp5l80tUti6k0Rfltymrx/aTkOre25nVTsExTILzwVxjjm2m76teucq
 WDylYYOanyZavG92pLV6RJOOm8+lSs1A3Xq6MjZbJy7zL6UG99mnOfdLRAeIrrp0KUB6bjqbPsL
 MSR5UP1RMz89w9oyLONZ09mSUnRVwDOmxzPTjBLb07/kMLl5s8Ks5dfndubzynazcz8Pe9uAAg2
 5xWAxwKgqPkxZR9oMMNkSh2sd5JActLo5/oiDCiXkWim12AcSfki/XKiEk7hUv5VcHExmabmn69
 A3HI1TgMxkrwkNv3A9IKbszzhKzxvvj2/QSHBJgANQ3IaY9XwkB8M2X2UKTu/YHZqN0LuRrjCnJ
 pYmruTTw6IhCbLR1DcvoPLxEBlJmzZ3rPfPMG83LMNS3F4SoA04ZCWPNYOed9dSOf3toxRlhPPv
 JS9IezgOlj5e7GDQsnxtiTLOJ9QThDQS/inIpC+xTTk2F9tWJbY=
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bb888284d7mr638356415e9.31.1795968623322; 
 Sun, 29 Nov 2026 08:10:23 -0800 (PST)
Received: from devhost1 (77-236-0-65.static.play.pl. [77.236.0.65])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884a15absm792546215e9.9.2026.11.29.08.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 08:10:22 -0800 (PST)
From: Alexander Shirokov <shirokovalexs@gmail.com>
To: buildroot@buildroot.org
Cc: Alexander Shirokov <shirokovalexs@gmail.com>
Date: Sun, 29 Nov 2026 17:10:05 +0100
Message-ID: <20261129161020.470765-1-shirokovalexs@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/zellij: bump to version 0.46.1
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog: https://github.com/zellij-org/zellij/blob/v0.46.1/CHANGELOG.md

Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>
---
 package/zellij/zellij.hash | 2 +-
 package/zellij/zellij.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/zellij/zellij.hash b/package/zellij/zellij.hash
index e4dd845709..599772e454 100644
--- a/package/zellij/zellij.hash
+++ b/package/zellij/zellij.hash
@@ -1,3 +1,3 @@
 # Locally generated
-sha256  6a6f3d554ef87a91801ffcdd5a8b6f0e6497faa29b9fb95984de6e66d5dd4b65  zellij-0.46.0-cargo6.tar.gz
+sha256  9ca1c4cb38a883608cd88856b640035e24f07e8ec882efa1fa3c12d72951013b  zellij-0.46.1-cargo6.tar.gz
 sha256  9aa6c363b18a48eeecbffe13ff390c76ede2c90eb37ba17dfbbaffc42892d87d  LICENSE.md
diff --git a/package/zellij/zellij.mk b/package/zellij/zellij.mk
index 18403a003b..8fcd8582d6 100644
--- a/package/zellij/zellij.mk
+++ b/package/zellij/zellij.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-ZELLIJ_VERSION = 0.46.0
+ZELLIJ_VERSION = 0.46.1
 ZELLIJ_SITE = $(call github,zellij-org,zellij,v$(ZELLIJ_VERSION))
 ZELLIJ_LICENSE = MIT
 ZELLIJ_LICENSE_FILES = LICENSE.md
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
