Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DB1606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 06:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bYW1/BKO;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=nEC1tu0Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0503360A8A;
	Tue,  8 Dec 2026 06:36:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ynu9cHsHXPNO; Tue,  8 Dec 2026 06:35:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F81860A73
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796711759;
	b=PhLi5mlZEoqeGZAu7FnOKbNEOcyZr49VvVwBFK+0H5RFjxrQBDxqtP/EbCTMHvVWGFZg
	 BHuqrkx4oP0Z1QpcarHHetaHd2KyLxkzL9AhPv18QSKgEJwGFsXo/tB9J2eMxWvIAH/Ou
	 un0jUwIlJYtZaex/3HU9zCL6eo6DaRHAhYjEiGL8wpCz46WVaeV1DGwJW2zbEfBMT9FJ7
	 KBOKyqBS2Gw/qZo8ulonofuUlUO9BmCoRZZ2sPxy3cce7K+usUH/E5uD6swamGRhslJpb
	 uvkbW7poaGvrApbNbjarsZ/YadXwmSEexoCD+n0YGtEbJvzQNcQJk5AHgbHwegkP59g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NeB4iS/IPe3s6iFcp9DBrwJt73Bl59imCEZYr6zKhIw=;
	b=FGm9AKR2q/qCqpJRJ5Gr9dUIvn2FwcN/bGng5sKNehlZO0sdGFmj8kRl+gUVfUHQFchS
	 6Di71ymO3ZPC+AGKbPjBQ9RdsnBOh8NjsQPA2R2wxAm7GOPCuq3yfp5u6ipMoIEtxZcSP
	 VT2osbm1xcvSaNpqUbnD4Xg2zhoOJ7emH/NhqqXdc9B78Ct/ciIQ1S6Wj8xJ9zRlIaWEG
	 gcf7UkIY8Q1bnuKvBnAIPDL7ZVKBTYIuLcTs583KQ/htpNEfaf21qfDk/BIh2/AtsZw4I
	 0vj4G7ebx0rvGSwzv8VGtgrBF1YHerOfrlh7SxN2RGjIwUx0z9DlAbV8fRHGSkh4Q+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=nEC1tu0Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796711759;
	bh=NeB4iS/IPe3s6iFcp9DBrwJt73Bl59imCEZYr6zKhIw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bYW1/BKO9vzVeeNBQHfSVwMAooyxewqO4iKgYb+Y3LOfit5bqsuQitCmjQLUJ4oJC
	 xTlVjRMoiBfERt5Nhl/ytBQbf4ktFef17dMO7iI4hwLXNWjsCHI3tqMUzTVloXwJi4
	 vT4EsL+txekQlOhSrWdrUTQ46D+mFFOQetqZ3UrITvd/UKByRjutyfrUIXPPxxLGPz
	 sUh1l0O6Re4n/CnTKjIyk08gThuRujSaJUMd7bK87j4r2XZxzbKAV6OMHHeorYEIRt
	 5jnFLqdNE23mguvi6pQLQghZL3RuHemkOV3AUZq7uPv4B/e+rIgRQVq3A3spK+CIyQ
	 LX5k49DLDrT5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F81860A73;
	Tue,  8 Dec 2026 06:35:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7BD0F49E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:35:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 46A0760A73
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:35:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qCeDprbtxalO for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 06:35:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD17C60808
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=nEC1tu0Y
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD17C60808
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796711728;
 bh=okUmuRpcrfAY8uv3OOAHV70UaRtjVlsSTnbfzRkv+PQ=;
 h=From:To:Subject:Date:From;
 b=nEC1tu0Y/2g/BRrUXB7z9CMqyTXAqtGO2skCCfQvUWUjyMnVFN+htM295xiJ4jMy+
 XlX81AwDZzKvKqDzThDYUu7LDzLV1KOvybAWPyyOeX+fEw0E/o8inI6iehKdlIERYI
 IJKfABvq/8k7exDdz7hxVaWEXwQ9c7nVMvJqimIjwgud9Rgo5yP7w+/kAoiYtRogKr
 zvn752yi3Ki2rREqHUoDw00rrvpsgBMGVd8WmD3xnumJuqlopvwD5WLZeCuqAgVAm/
 2VgHVtxmJHKXZy+FgW/x3w8mZ3XsCqLQBjaA4xsFPY5+rIp/hqtZwntp6BgG5zCsMd
 K0ncb+ru2+L+A==
X-KAS-Sym: v3:f51bdf72230551df:cWrWXsRJ9MXHl7NLLFUs3HyxT4czH9QT257eqWKO9JDnN
 +56JK5o8ffiKF1NsRf9eQPkT/Mim3HHGXvzrxeqGZaoISK3tn6hcR+HklsVzAfQ2cx3DL47RuW8
 LFBzQ7cO8ahIqxWbTczbhAQ9ih5agqkT8pyHBJJwQWU559cTxTdUNGcLAzohw+1xsj5l7nrnlCH
 JYQ9xpKv6mLLxl6eY9opZvhZPeLKAVw47yUcSZquTWnY/S9vF6IwzWIVb65xHcTLTg9Ze8LVpGN
 0dF0E1UWUzoSiEzanOT9K/V5J3VeVYKrCcUnpFHLeYQUEI3zxZzQdW/K2SeiRmRDmGoVJsYw==:
 bxMfYStevXGfneCv9KmY87MkQAFKW7gfS7gBI00+uqdVhZm5CkpCB7V7dwk8kMXVmlpBDfSbJfi
 UzQ1HCVzKEn6S37MGM3K1kVkMk7r/Z5cJdmipnj2lTtRZUwP2AuqiF6MkeBZIHZS81X3OriHHFE
 1Xfuxrr8+FzI3nebW7jzdu3/agGJfoCb0m0nveldoFYYHLoj8MM0tWXPMV0C42WrfNY6E2L/p9M
 wbrin5Pfs82uw9lK1ioGOPEVcTVA8nLs3D0vNbFsT0xm4wGrIGxc2qz6r9+/B5ivSfXRQbDkhHm
 8oYvgVmcABZLb3oAPEnrR79tUQxHOFCyRDi4qnkCEFoyoJcbwOCQSgWAF2H08GRh+abnMoZ1q/c
 fjDvgvUNQa6P1ia7U/It3nTzwF2/qU0UR4jgmEI6QXCTscr+dC7wzHmxO88rjGHespBW2ocmhmj
 suXN5KOtnHuD62ASkzLziuRPt65p4W7KrNkBQVU3aHsKZcYuWeXx2fs/zI1tKQX5iFsHzNt42Q5
 TMUC2vLOEO2rRzXUHb2g8QCFtdm63X2LT0uPConw9KyqVxVBj9JkDwwlvjLWXQevQMW838=
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 05167A4C5BF0
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 07:35:28 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57820)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xaonP-000000002td-49Tq
 for buildroot@buildroot.org; Tue, 08 Dec 2026 07:35:27 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 07:35:26 +0100
Message-ID: <20261208063527.49854-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/2] package/kodi-peripheral-joystick: bump
 version to 22.1.0-Piers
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/xbmc/peripheral.joystick/compare/22.0.12-Piers...22.1.0-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash | 2 +-
 package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash
index e57e020ca0..867684d133 100644
--- a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash
+++ b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  cf79e4bb8d413d930fc0821200144a22fb3c0e38a58c04119e4e4134a848b0cf  kodi-peripheral-joystick-22.0.12-Piers.tar.gz
+sha256  1e9a17b4fa4e5e5f1301b414140f31e256440c126577e4538cea3dfb0bb09997  kodi-peripheral-joystick-22.1.0-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk
index 73c8a675e8..86f53ce32a 100644
--- a/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk
+++ b/package/kodi-peripheral-joystick/kodi-peripheral-joystick.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PERIPHERAL_JOYSTICK_VERSION = 22.0.12-Piers
+KODI_PERIPHERAL_JOYSTICK_VERSION = 22.1.0-Piers
 KODI_PERIPHERAL_JOYSTICK_SITE = $(call github,xbmc,peripheral.joystick,$(KODI_PERIPHERAL_JOYSTICK_VERSION))
 KODI_PERIPHERAL_JOYSTICK_LICENSE = GPL-2.0+
 KODI_PERIPHERAL_JOYSTICK_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
