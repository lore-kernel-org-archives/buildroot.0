Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA3F606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 14:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iVjSF0hc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jG/4euvg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5E0BD404F4;
	Mon, 28 Dec 2026 14:41:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id um4RMH8GUdIu; Mon, 28 Dec 2026 14:41:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A9B1C404D0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798468898;
	b=hTZ+X/RngSZoe2pDf+43/ECMOJBsLELCfx6aIxNSYWlxXH9IVoBsU9Ne+yv6ePq1p6Bi
	 mIRz56gJMPEAkoMH0dHnCYY9qUK7zvbkoC8vu1y87mv188x33CbF3Tx0ROU28hbvP2a57
	 RRIQ4XlPqe4dfPXSisn2ZjV6qfMpKBT+7XuUeB5QrksnZy2T1Fr7ivKQUUEDG7ffSshOk
	 VQojwVDU8pvG0npYXgOvreXRsr+pzcP6qmEFIV87OIM8IbKIVnjME4rXB+AGVVUYMaNYZ
	 SSFDUk88KdGnmH/RDm5amxPIdz0f5V7pHSzHPrgCRuHg44IiOXVZ6VLhq+1bdZttEyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798468898;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:From:Date:To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=BlRkCy4rokf0Qb+xG7JyfLMAsxgXLf2JXEFZ1nUCO8M=;
	b=ghTWXHZZWoLTDywxaTrQMv9Uyj6GbCRY6opcgOxpHR8h0KnvWqlm6X8kNL1ciW3NZDtV
	 PoujTvxz5lfGH1IMCUxyNuFsjq7S8uRgXhdB9HBEex7lyRpLyenKxKdH2MVSRUCsFiKpU
	 synga2110KL/46f888OY4Vx9MAbwUMobbqvh94uUOSN/GUJxhMbu/gwo+5Tz2mL6xlsPL
	 fmCmUFlFb+s3v9pal67m5ccCbCl3ilzfs2zfxb4Gg8U8NK0aUzVNM9oh1C3vK6Jv9TXYV
	 L/G1oDQadFaOJ7al4oFr+xLAtZ/cosf2A6v4md85UvLCRaq3kTIdUxrG6NVKQUZRowQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="jG/4euvg";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798468898;
	bh=BlRkCy4rokf0Qb+xG7JyfLMAsxgXLf2JXEFZ1nUCO8M=;
	h=From:Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=iVjSF0hcm9A0a9fs+9iyrI8rf2NAcIe2lPGbYM9brLOI4RLUukyTzV/nTaJ47we2R
	 p6VYSOgTtzA7P6Rt3nooS9QxRzQmYWA9FDPJP74RMcYpQ2+W99rC7JHW7jyholD3Gc
	 qkVdCOwAskeA4vovQdrWNUwl+ZWbJs4Mw8qKv9YQa4gyFQq05WmQZYjprMDoxqWa6o
	 mhTJ9JJoTdTHNDKcUP6gICZGix5QSUHTA+FOc1c8fD4lyjYTn/bA81Qw5IafgFe3DT
	 o15ZBwMWM/78RL2m8XF4Kpq9Et0KMzTNZ3H70KhgEJMa4/bcYdKkmLdcMIV8RcWza0
	 3XXBwSSkf25+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9B1C404D0;
	Mon, 28 Dec 2026 14:41:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 25FC743
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:41:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0B9DD404D0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:41:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kZqe0HKBzJYo for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 14:41:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CD31940462
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=jG/4euvg
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CD31940462
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 14:41:33 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id iBukxKWtsFYYXiBukxZJpl; Mon, 28 Dec 2026 15:41:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798468890; bh=rKLwRtKvXsDdybaT0PlxmbKDfQi9xMcqdxl0Es2CmCU=;
 h=From:Date:Subject:To;
 b=jG/4euvg8vn9ofipR+y/rJ6vwXNoWUSJn+eMjvGu1negFejsUdQD5cR8DmPXvvNwO
 JNgHWNe36ZLipYnLWUy+Ik+Q9l/sat6rshAAdgl6bJNeihy8Xu4zhBCW7hUH4inFQ/
 RGifKDJnzQNarln9WZtE6gWPJ5MTpS5gb5L/W2gOwRLtHs6Vgtcph9F/Mmkpm0+6sc
 y3AJUp9c+xosJBPrLjfr1V82wGHhd/EtU+ZZGr1C0L4tTZgNGkvjGBY1wvqqwUKWkr
 nh4C79CkXVyip8osmR5aZLEqam5w02pboO805ZTFw++TX3RBQbErwGWuzyCXkaY0e0
 0ChMnNAMi5VdQ==
Message-ID: <b38dc082fc8d04db0d0503dabcfb332a4eab0b0f.1798468890.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 28 Dec 2026 15:41:16 +0100
To: buildroot@buildroot.org
X-CMAE-Envelope: MS4xfHjWLHR4p+UIe5ooPylAYoLO/kvqDiIdHeYtnSVUR0cO6d5uaDhKtnwGKiPxovwA/SyijkinQefVm5HpIMap6KpXO0zb95gUmG5IwrwLJ6Xzb6/keVI8
 rvrs7a9zqO1sXFiWhfndNWF/FvcI/uzwkEz40AxsFb1dIQo9Y4cR5q3JCJtIkTblif1M6yMPgcadd9EwMxilOBVtm0YCxo7IHN3JS5eSXrizcj60JOUojGp8
 USe7kPxV94odFOyI9WC/Zg==
Subject: [Buildroot] [PATCH] DEVELOPERS: remove Grzegorz Blach
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mail to grzegorz@blach.pl bounces. When contacted at a newer address,
Grzegorz asked to be removed.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/DEVELOPERS b/DEVELOPERS
index 1756951c62..5d8bb02c96 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1448,25 +1448,6 @@ F:	package/libnice/
 F:	package/libsrtp/
 F:	package/sofia-sip/
 
-N:	Grzegorz Blach <grzegorz@blach.pl>
-F:	fs/f2fs/
-F:	package/bluez5_utils-headers/
-F:	package/f2fs-tools/
-F:	package/graphicsmagick/
-F:	package/python-aioblescan/
-F:	package/python-bluezero/
-F:	package/python-crontab/
-F:	package/python-falcon/
-F:	package/python-ifaddr/
-F:	package/python-hiredis/
-F:	package/python-mimeparse/
-F:	package/python-pigpio/
-F:	package/python-pyjwt/
-F:	package/python-redis/
-F:	package/python-rpi-ws281x/
-F:	package/python-wtforms/
-F:	package/rpi-rgb-led-matrix/
-
 N:	Guillaume Chaye <guillaume.chaye@zeetim.com>
 F:	package/sane-airscan/
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
