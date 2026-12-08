Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D9E606A333
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 06:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qm2y7Yal;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=noqgEHH+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8474360A90;
	Tue,  8 Dec 2026 06:36:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3qhRg9j7I5ya; Tue,  8 Dec 2026 06:36:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 92B3260A81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796711766;
	b=VJmKTkiofccHLztil6u7l85a3yohSfDlkcg9gatNnil/EdFYSJ8yPfc/hlWnoQcLXDvM
	 7NLBy+z07ZLZg1uQCq3CX13nxkReOC4oIgdtCNXocEshamHKlRItgqVGlD1H5xKWaQ5qB
	 lY9yvQGkQJwAgF0rUhqMzAki99DBZ4kvUl/GAPq7d7fy4goKGbhjYQ6ujUvUFPC/QApfx
	 49wlkMO/bCRZGgqY9MPYt1HAC9Eub8LZen1OdA+MXix/b9vkXEpZoU9BTi2vMxiCtlK1U
	 XWBapU/DW89+/mAE6olhR3efXvfS/XZdZ/MtW+apkdv83cpFzA/l4NjuzO2sK/3dP8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=GGnAtw77OIaax0ir/PgnKcpEhfkQmBoDtqSbN9DiXnQ=;
	b=FAIDlzXgtPFEbCQSL8bzBNfFyWjBXPXrEmdiGT/6fJlavLyFlrn2/WEapdQj16Ekup73
	 POsK7hhr2jHdwpihbZnMgN/sV8tKnf/NKXRFrfcUNlVtCFAmYl/Vc20eWlgChxWKMr3yt
	 gWvIm5wpeLLEFbwK6C4V6gV/nqb7+8CBZw7hdm0yzxcMIBHUkDLSyABPnh8C2uY7v/Bae
	 woNUazOHS70ziB+EvUv1Wn0ZN/mzQGsBImEdgHsrabceoQujjX+Sg3ZYyKOTuV2EaVf+P
	 EE7QFxC5oGjAkZtthSNNdRYytl6QmiJ5805XP8SYLjzj/4UxhSFrx7d/2bgMPcDB/fQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796711766;
	bh=GGnAtw77OIaax0ir/PgnKcpEhfkQmBoDtqSbN9DiXnQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qm2y7YalQHiZ0sddh7N2wYnMne8siTsJdkD3gWHU2aPix8CeBg3TxjijVHI0x3F6K
	 n+yfWPSWeDUXyK+WDxSCnZzSSC5cKq1xbrz7atNM0O8K5nu36KfXfq3FhE4ITUJu5X
	 Pqba3s4HdtDBXbfe4LVNdAj5c2HjO3mabaEBaT2foue4DSm25OAXjl9btMrgJfgKks
	 wF9IqFIVVGoWlo16leI45qk4+Wf450/sPgh/yG+2jsDRaE4Maly72i0dbjBieptt24
	 RXYLZlIV6zXn4X39AMRIWgDOqiTHobJwpJ+1/oYg3xny+Er9V1+QH1I7UEyUjsvXtY
	 V2ouxgXCV00bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92B3260A81;
	Tue,  8 Dec 2026 06:36:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E46CF2FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:36:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 173534039F
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:35:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bq32LjL8IjLb for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 06:35:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B62AF4007E
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=noqgEHH+
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B62AF4007E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796711728;
 bh=4uL9SCJ0LmvVYqrwvgDQCRQNApRLu2aRQdXAMWdNTWg=;
 h=From:To:Subject:Date:In-Reply-To:From;
 b=noqgEHH+UnPK67cuFflVzGstJ0+TzzE208ZUnnUi6mYkgMqPSF4jd5vZs4tZoXff5
 JGr07zi0x8Y6zaXot/f+qfN8CatOChGBIzCXVDgzASYcPhtT4Cov2Nx2MHLPDx/+fW
 tcAhMdSvjcQPqIQsqtHU9JnfnrQuHkejiVuLcb6/ob2mYpY6IolljGWG+HMFBx5gis
 Su7+jpfo7EJ+RaZ84ZWcnRpLWMNaERkMyF+1c1G/9fwUQNTcEQW+cCN9hxoahUJCTo
 1WtxGEaHwBVvx66bCb9azN5b5xVHfJtaGwezcwFTv7ELgkOtscS/Sx5UkCDwY/6srt
 tCj0PBVQaLi5Q==
X-KAS-Sym: v3:f51bdf72230551df:cWrWXsRJ9MXHl7NLLFUs3HyxT4czH9QT257eqWKO9JDnN
 +56JK5o8ffiKF1NsRf9eQPkT/Mim3HHGXvzrxeqGZaoISK3tn6hcR+HklsVzAfQ2cx3DL47RuW8
 LFBzQ7cO8ahIqxWbTczbhAQ9ih5agqkT8pyHBJJwQWU559cTxTdUNGcLAzohw+1xsj5l7nrnlCH
 JYQ9xpKv6mLLxl6eY9opZvhZPeLKAVw47yUcSZquTWnY/S9vF6IwzWIVb65xHcTLTg9Ze8LVpGN
 0dF0E1UWUzoSiEzanOT9K/V5J3VeVYKrCcUnpFHLeYQUEI3zxZzQdW/K2SeiRmRDmGoVJsYw==:
 mf5MbJsCt+218Mr96Ib4CPsN7rQxtQw03hnRwRnZK1nrL99bHxyywoDdJ1H1wh+M9Fv708NRuIc
 Qb580C1RUSK8sdH7l/HokaG17X7JUSJq8acpYWWdUWOnqdzmC1qr9Qr2mJr+Ul++DF8JpWGhmYc
 smYGngXdhpVFBC31rVgrBNswg0b3XdyRnUH9LsUr6gh7Yx7Mjh9GST49LkDPbhH6iWthp0xqt9d
 3nvgDK73YmgoeHWR5jc5S8asLEkvBSk+0AyfimdKScABq/IBgwXi+mTt+huG4wsE6BtTbeSgrCt
 cvIBE7H3Z0TfJiJzsn+Mb7/rEGoAQrqmeEVV9yLelHA+QmafBOJ0fpkn6IUfYd4PvPzu3QQ+wMw
 UFCqeDG29q/ex5B8La78QPPV7Bm3Ht2rXZRCn8BqCqU/aLCyUb48yk0F1qVSSxYceMI/v57hIMZ
 yBgb3J8w2jiQHGFmGD9wfAQbgp4s6lOy3rWDJjR8hiharxPw7oc0rDjILo9i4hgBR3F893oK7JP
 MQRsAefEg7fE2zN64YzpOOo5IM6dKtWvnPwo1NqC28W92c/U5+3tBEHz6G65zuENKaqP4c=
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 11080A4C5BF2
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 07:35:28 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57820)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xaonQ-000000002td-0FU3
 for buildroot@buildroot.org; Tue, 08 Dec 2026 07:35:27 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 07:35:27 +0100
Message-ID: <20261208063527.49854-2-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208063527.49854-1-bernd@kuhls.net>
References: <20261208063527.49854-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 2/2] package/kodi-peripheral-xarcade: bump
 version to 22.0.4-Piers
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

https://github.com/kodi-game/peripheral.xarcade/releases/tag/22.0.4-Piers

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.hash | 2 +-
 package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.hash b/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.hash
index 2791ce3074..94400eee68 100644
--- a/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.hash
+++ b/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  ca391349b0184083ee76918ae37359f2df541597812476c4a18b0c5e0b3d62d1  kodi-peripheral-xarcade-22.0.3-Piers.tar.gz
+sha256  5821b14ce5ef8c4983f7d9bddff576339dfa5d5aa85ad9765eaeba2a4f1f12f4  kodi-peripheral-xarcade-22.0.4-Piers.tar.gz
 sha256  310782e1abd43c4de6217c513e328bddf999d39302d67c6e05b10a59959827af  LICENSE.md
diff --git a/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.mk b/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.mk
index 0fda4dbdfa..8eadbed14b 100644
--- a/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.mk
+++ b/package/kodi-peripheral-xarcade/kodi-peripheral-xarcade.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-KODI_PERIPHERAL_XARCADE_VERSION = 22.0.3-Piers
+KODI_PERIPHERAL_XARCADE_VERSION = 22.0.4-Piers
 KODI_PERIPHERAL_XARCADE_SITE = $(call github,kodi-game,peripheral.xarcade,$(KODI_PERIPHERAL_XARCADE_VERSION))
 KODI_PERIPHERAL_XARCADE_LICENSE = GPL-2.0+
 KODI_PERIPHERAL_XARCADE_LICENSE_FILES = LICENSE.md
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
