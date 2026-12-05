Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C836D606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Qa8HW3h1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=IvIlGFYg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 952BB6066C;
	Sat,  5 Dec 2026 09:23:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBBeOWjHBvB1; Sat,  5 Dec 2026 09:23:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 95E44605E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796462615;
	b=ohdTBsO+gUtBnXDJTaK1/9x28QOEWBIsyI0tjvQ2jxVqPgLlzE0IxsmbSNCqQbE9R3zW
	 j027T4Zxrmg5XN9KRWhVBndb7HPcpvN2PDynntCGzrlJ9udGp6bjJO4W7yecIwRpgvLGr
	 H/C4fnEc+3sj5ESZ40aLe0sGfnB0VvHxe8gNg3kWeb0yNMiyEqef+TzHc3MiggONPVhJP
	 CoR1Ueezg/BA/sOelYtOCXRrxbNvNDvURcgrz+1YGQYBVe+9fuxkzbDkAOrhwwSvB10pZ
	 SHTEPeJFG5VXtrNytspxVATXQwRaAvj+KeUKElS11+czMxZTtqOxYkVz0zsm/0hEd3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462615;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=M864WW7jR+uDSTWcJuDkyYPoRF7hVxIEypN60uF86/Q=;
	b=I1MM0p9gP6DZAnCdq+OliPfdTsuliGDEALYyABCfa50kCX+ZCfqyc4ezuwGzutkyLYRw
	 rAX9orPmu/8RGwMIV6dZpVkNFpKC+JmpxpBrR8TaSVSjNCna9XVpGENKv7P4ZhM/xnwQH
	 Y23g7OpfIC0cbv7H2MEWa63K1I8TSmPo40eCe+6+32XN2am1DtcTkW7mdvIjZK1pDJBPK
	 u/tNe5F6djMCMk5ZwrR50vnYPtWuxhfWIxchHO8vw38GBP/pnGhHzFbag25x/bTLuNoFl
	 kNMMedHt0+ovk7CCEYjLBhRbWTEDkcZ3b//lVNOR1IZhjpWhQaU1ziICdssNU4Jww7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796462615;
	bh=M864WW7jR+uDSTWcJuDkyYPoRF7hVxIEypN60uF86/Q=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Qa8HW3h1n+atbLGJFyyab10Avpm/KJ9tGsI4FbB8G5QDYeH8t7/j4CLD1Pq6nZNY3
	 8s3DxlOYogzvSAxHK/UKXCQSFMjDC0shXKu9xQQ1rT7IOQfBBODGcHrZjS5QyvCOIY
	 SUo8U0wIhuRJjKbQj+IIpihsRh8KH/mCHRXr8s3dbGVUwBej1l3cNmPxQjrg1XKmmI
	 8yIh9PqxBvSD+WZXeXTuYZ/QJ26m2pjg1JPJqGyOTq2WNNkObuncfZcQTPqxRjANXS
	 MMC/Aax7N62sdmZuZD3PHX2mPG6cjDSylSf/JoyqXsv38zUyWgCeN9BS72RBORIvUF
	 AXzWGf2fnEzuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95E44605E8;
	Sat,  5 Dec 2026 09:23:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D1B832C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:23:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B475440098
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:23:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cuy34LFznBCS for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:23:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B6CAF40081
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=IvIlGFYg
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B6CAF40081
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796462609;
 bh=wq5Hrh8OeifLb2nWMVYGw8hSF4kd3h8aQcClmgYVIsc=;
 h=From:To:Cc:Subject:Date:From;
 b=IvIlGFYgA44Uz3Bei7G96YPrk2xbjA4LNoekT8KJHuEMI1SRxvp+Rf03kznQ12VpK
 GAoiqAsWCoeW6wYasFkvwUgkfzTPvH8B+m6npzWCJZIlIT4wZkbNPUg7QfqHWQLXWn
 dSnakNIe/zrf+/406TgyUIwM20JpazBR1weO+zU+oKDaMx8TRPjEMCxAdgDLqJxsY2
 gzaAj4mTot48WepfBl9KVVxDY6REMG/G/V06mnc6m/2ZK2JV8oUzaDpFk1FW0vlDlT
 jEv3kj+MwIJqUciicsG5tDhd0q3fRida/MRtafLPk0PiV/rPlRHufp0d9mYZ41DTlJ
 PM5sCPaaxtlxw==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 vp993Hbrg5ixLWCDZbHM7EvjWXk60cQ61jYtaeY6iyCn9tQ8mwRfDh8yMkAdqWyWrDWz17kW4gD
 COB5s+wn+lDKhl19b+Ggi2n7gf1f9oTeB0Ij9K+/HQcFJfRa82oe3z6LYc6icNPMSuh5bF6+20C
 A4YjLsA2VqM4d7rmNw7lKFBayh70K+Icwhb5Jr3WFHicvypi64Wr37QbtIIJjrMmYMiSFrGNi/q
 Dkfry6ZlarzHvluDx6AjJHYCrxsw6TPo3t29eXEomN5AyFe6ukpblrz3X4wj3kk8LXsXuvrsQ3d
 5QsaEu1IlahyT9Hbzm2kqokPbZbulNoNUqeSbDMCsEdNR0PadI6fztnNpTn32EFP286naokdFFP
 G0dW7nlUxkPTiMCxmH9l14DbGepfPBUGBj98wXZYoMaBESm5Rs2Uk3VdThN+BB1OE3XvVIEgQoU
 IRkcRx4GiybM6CoCggWe03cvimHjk3Z/Zu+WF2iwZVjKc6Y29kI5KmtRp7iepQL4wZk/mgobm4z
 DepM6RQjO7BU0L8MR0XLkicyqyCC3CpMzD4TvONDi0gFGA9ESGCiBZVd2OzTJp7d5ivUEju+7Sp
 j15oC3fE+Y1bJjED4anxDvcXA5UBrw3iRxHXkOSMAS1rt50I7VnJwPhE1oo=
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id C6B72A4C53AD;
 Sat,  5 Dec 2026 10:23:29 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:43054)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZlzN-0000000053i-0n6k;
 Sat, 05 Dec 2026 09:23:29 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Sat,  5 Dec 2026 10:23:29 +0100
Message-ID: <20261205092329.28904-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.3.1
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

https://gitlab.freedesktop.org/mesa/mesa/-/blob/mesa-26.3.0/docs/relnotes/26.3.0.rst
https://lists.freedesktop.org/archives/mesa-announce/2026-November/000875.html
https://lists.freedesktop.org/archives/mesa-announce/2026-November/000876.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/157aed535a0ab19fb566e8c2f426602e4fec2d46

 package/mesa3d-headers/mesa3d-headers.mk | 2 +-
 package/mesa3d/mesa3d.hash               | 6 +++---
 package/mesa3d/mesa3d.mk                 | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/mesa3d-headers/mesa3d-headers.mk b/package/mesa3d-headers/mesa3d-headers.mk
index 8e7d3dfd6f..42091f4f9e 100644
--- a/package/mesa3d-headers/mesa3d-headers.mk
+++ b/package/mesa3d-headers/mesa3d-headers.mk
@@ -12,7 +12,7 @@ endif
 
 # Not possible to directly refer to mesa3d variables, because of
 # first/second expansion trickery...
-MESA3D_HEADERS_VERSION = 26.3.0
+MESA3D_HEADERS_VERSION = 26.3.1
 MESA3D_HEADERS_SOURCE = mesa-$(MESA3D_HEADERS_VERSION).tar.xz
 MESA3D_HEADERS_SITE = https://archive.mesa3d.org
 MESA3D_HEADERS_DL_SUBDIR = mesa3d
diff --git a/package/mesa3d/mesa3d.hash b/package/mesa3d/mesa3d.hash
index 58e5817ef4..1a3d9e3ece 100644
--- a/package/mesa3d/mesa3d.hash
+++ b/package/mesa3d/mesa3d.hash
@@ -1,6 +1,6 @@
-# From https://lists.freedesktop.org/archives/mesa-announce/2026-November/000875.html
-sha256  91d729aa68bb89e4ec857841300bbe922bcb3e52b1f97566ca83930d3b28343a  mesa-26.3.0.tar.xz
-sha512  b4abd266ecaf813ef078a0461bcdf7c03d2ecddeb5b6e1c51054fb0afe0d830c0f27fc78f0effe68df5ea7b48f76f4e6ca36ed9afe98513f0e4bf8e0bbbe96dd  mesa-26.3.0.tar.xz
+# From https://lists.freedesktop.org/archives/mesa-announce/2026-November/000876.html
+sha256  4e4e438eac7b840a9383988cbb7c08dad8041da544b9319fc26d319fa7348961  mesa-26.3.1.tar.xz
+sha512  9d56fe98a0b3199f671363c1e3c195eaf5a7465cff6b4fddf6663ca2272537f950b666c466468f5e94318d660f6ef503c4e523feda42c0d1ef89b31392a26272  mesa-26.3.1.tar.xz
 # License
 sha256  0d1a0472ecc81830e75c20d59b0ea02841e3db21255e0ebad97ab682c54d6615  docs/license.rst
 sha256  323c587d0ccf10e376f8bf9a7f31fb4ca6078105194b42e0b1e0ee2bc9bde71f  licenses/MIT
diff --git a/package/mesa3d/mesa3d.mk b/package/mesa3d/mesa3d.mk
index fe62de1446..1f20df6344 100644
--- a/package/mesa3d/mesa3d.mk
+++ b/package/mesa3d/mesa3d.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # When updating the version, please also update mesa3d-headers
-MESA3D_VERSION = 26.3.0
+MESA3D_VERSION = 26.3.1
 MESA3D_SOURCE = mesa-$(MESA3D_VERSION).tar.xz
 MESA3D_SITE = https://archive.mesa3d.org
 MESA3D_LICENSE = MIT, SGI, Khronos
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
