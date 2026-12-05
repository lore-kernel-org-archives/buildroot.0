Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73C8606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KXO/4C4e
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5B4C8114F;
	Sat,  5 Dec 2026 14:03:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edJl1tHaRthT; Sat,  5 Dec 2026 14:03:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B3C1081102
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479417;
	b=gdBRHhx6+8ZUrtLMEvcCxmX2tvgdfsXiCtxbFz80fWsrqz/plFBr944R3PCm03tlPGlu
	 em2gqJPwnQkXGe5N3kT3DoAYcC6NMZuvFs+JQz00wlH+X3SmXzug/Q36VlPsb7cwLMb4U
	 reaAI0o7iCFYcW5JIqz6DKE71CoXV2arZ4UN+PlijJ8CIgDB8fXmSfAtEnrvzDhOnpbVb
	 AF9do567hsu3g/ftf6+mKBGLhU0KSky2HXP19mVXKJHFfHiQ3NgDjkA4fOBL4pthm6kvL
	 S+h4CK0e1IqR/1SrEFzXIhJ0U1mWnOy/TE0CGqVJh0mJs/ipxRM6VWr5O9m72QC4m5A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479417;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=T4Emj9gOm/CaUBrrzyWYlHckeany0VF3KfpK1GO3oOE=;
	b=L4y4b/JrCaehtLgC2w2y605xPRNWuhb4TzlCOyN0bQfk3afJ5sAbp1rE7RHrVz/XDmfd
	 WchsIRC7/C6oxHuswhMT2LcsdHCNCeO6MubQFWu9iYu3a7Cp4XBoELafWHgn1rf1Gin8Y
	 JukZPeWf9bqdvqLy5VKs/OJfTbPJ6kQYI3Sit97XbOdn3+PhXWP7MqZxPVcTKL1kmXQg/
	 rFliRex+KV+TvdNUXR94OAM8L4y+Ewf/Z1F+tXV4SnCAn4MkshuHcfAwBTikrFo+L8GXb
	 WsCWx/v9ea70qofwgZGCwIBsKn7z9rfVn6cdB2cw68iEdYtbgP/GtOvCGqnuF3ty+Tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=none header.from=devoogdt.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479417;
	bh=T4Emj9gOm/CaUBrrzyWYlHckeany0VF3KfpK1GO3oOE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KXO/4C4effg4FkECHXb42+VeN0kGDf25gP7ipvJSWRQSjobJW5Vs8uhbuM/GMnWEJ
	 2Mh7fbG+kYBkLM9ilTvStYbmdQV6OfUgMBFQwcgDfrrhgsgAnx9E4d2I8xXreCEmwQ
	 tOYbJxXgBPmuYMIBrrJucOkzaO+FI6wIqnbzyg+Woa9Dix8Iy+vyYHD+eUNR7N4jBD
	 L2N54YQJjgkvDTNr1rhiNoB5XhGz8FYaRhefFDiPibJ0KcjiZLwNcBiy4fv1RSusuh
	 3JoN9cb1SsaXQ/UR2t5Dyx4CmRb+S4qX+P1DLPodIZuELoJM/6YmPnAId1S2LpRS1h
	 b5DZW0jyar6Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3C1081102;
	Sat,  5 Dec 2026 14:03:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2262D36A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 13E5E8110E
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e05ZWX1M-P3F for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 00237812C6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=209.85.221.54
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.221.54;
 helo=mail-wr1-f54.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 00237812C6
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:31 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso791105f8f.2
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479410; x=1797084210;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PKNP1fd9tfVwjLPnKuP1EmOMkZ8bP9RW6sEOXDgWNew=;
 b=jHvjeXm/9aCP4139c8ZsIgFxJdBKHHNcA5fZDULJz1Jvg0ULFaUc7DdF4lyhE+o0P7
 bokbsVWKQxqXSukFM6E/QUu9H2NN+C6vjTS3+etSNEyDxxE/palhYA00QwWeZxUqokJ1
 IjuPiumXgyM7W8i0M4LkYsuIRVeOo746EienaCIVyc4PSLUwuq/LF81JOzYuthwUq3IN
 9A5zxkUgVcdeS6OnRghQrsJM0ugJSm+UJbUPtxR7mD3QuDyweCpbnl79PE5a4qk0zAkb
 hXD09dVNAQP9KSEyc9Nu3HZXrRh3O6/uBk7qPfd4dUGK8GcES+zQ4GG9GZtAI4F15cBd
 yiCQ==
X-Gm-Message-State: AB4q+uFYHuA08EJ15PCfOC/srUkaA0aSk0bMkcB5jla+4v5Red3r9+B/
 hiKjEXMIaThAF8B8S4yZniqCNUHAyQq6sTkaGVW3y0faBes+KtN/AlWcElXZqXiJyKLRHw==
X-Gm-Gg: AZFdTZfBz/JE164rMmpCbllJKPU8JqKVPR694ayMLyPeZHWpvkz2XzxCMsSoGeGN7GN
 5X7OfcJszasGbho+e85qKeDx+q4Fb+IszxJQSv0+pPBQ+nGD6drSTkdo1y0PRstpPBjT6112cae
 M7bg+KVouCotAEVzpe677VxMq4TvrVX2sSWAKwiywSIxXqxjzveV8cAjVG752e55Yx7JPJKSkQm
 jG6ALw467S3ses3LWhaeRdUcUYdweUfAemprMD3/DvWBFhzSpADVfP3IL7eUuxSevCnXo7yVKhX
 pMrOuloniGk3p9xrbtuKwBUiW/94nbCQVn4XtJIMJdBETOUmpkmqGq/CC+M05Unop/ch2NNEaAO
 8eZ81eCh4qglUBFuWhqr67gw/Bo4cXZnb51Isoi3Kkp0CbMxfWytQt7CrO6gkMOya9mIO2cq42G
 ZYcrtCwWDcGqHxXukAGNr9doZ7Tx6XcWzrEGvQEV4zf6crF60Jdp7I2CzoZ/bgLiWfydw4gGYY2
 Y1aiYoRaR16raulbMjvz4KVJPZj5CwPHnP1lW4txTRYyvrcrFcqF2K+vosuAAKdqk7trxnPLDBd
 idZtjCa6JU4ePGWGZa4LB+GDU7OlqcqrVtzm808h/IrWM075UjyNobvVXG2djZbcwGmRcZIv34h
 jAw+ROFj3uIg62M2hOMhbHvu5tyP96IP1ZSQyms8kBo7uM+WSM3outAeO6uMrXGWn
X-Received: by 2002:a5d:584c:0:b0:4ca:79b7:2a5d with SMTP id
 ffacd0b85a97d-4d1e974e5b4mr10495600f8f.26.1796479409940; 
 Sat, 05 Dec 2026 06:03:29 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:29 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:08 +0100
Message-ID: <20261205140310.2400263-10-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 10/11] package/wayland-protocols: add hash
 source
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

wayland-protocols provides an official hash for its releases,
so use it.

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 package/wayland-protocols/wayland-protocols.hash | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/package/wayland-protocols/wayland-protocols.hash b/package/wayland-protocols/wayland-protocols.hash
index 8a64d95445c..df44e499771 100644
--- a/package/wayland-protocols/wayland-protocols.hash
+++ b/package/wayland-protocols/wayland-protocols.hash
@@ -1,4 +1,3 @@
-# Locally computed
+# From https://gitlab.freedesktop.org/wayland/wayland-protocols/-/releases/1.50/downloads/wayland-protocols-1.50.tar.xz.sha256sum
 sha256  4460c20cfcf68b994a5ee206ed15fc19ad312f16c96075186e83b0e3f4aa48a5  wayland-protocols-1.50.tar.xz
-sha512  12cdc1c1d45e547f4216445f8f21a58cf3979bcf291ebc0270eda716af2fa39e482eb37c88edce9768a299b8da832421ef3cac64eb3abd5b2230a5d5f488f171  wayland-protocols-1.50.tar.xz
 sha256  f1a2b233e8a9a71c40f4aa885be08a0842ac85bb8588703c1dd7e6e6502e3124  COPYING
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
