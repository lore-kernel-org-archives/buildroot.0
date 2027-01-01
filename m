Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4890A606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 10:29:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O7loei4+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=HhnRGCB5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02F9B80BEC;
	Fri,  1 Jan 2027 10:29:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XbIsqQ3n5zfT; Fri,  1 Jan 2027 10:29:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BBEB880BD2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798799345;
	b=GeQ64Ldf4iw0w2nxI8Fj4eQyXFajHvOC73Owna5b4QW87lLV01tS0/iWitGDHGNduQW/
	 LlSg21RN++9YCrumnntDGhjbeQN/JLx+9KXfVoGxtHWL4R7UdpPkdOHmOePR6BgotEDFo
	 Qgy7C7kLTn31H2uu6rys+5BhlTvYG1PlnEzQD5q3ZPLOG+dn2WjWLzRODIPAaDkK9iB2X
	 0J8X5dFJrnbatdb/vKjZnJIXcJyYqtnjr9U82gKhZ5bjSbsY86FawiZ0Es2oEj1KwxmDv
	 B0v/ZRcOqOpPiu9X5px5yfxYz3j61lNeWxF4d22A9RVYQCf91nKHMe8/oBxOSXk5Y/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798799345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=irG2pN/003DOjlBPcY6984GarqJWSOu0Cl5rzTLAuzs=;
	b=UxfOpTQ2Zw+J+iVUSz5Mm2g2J/oLRSrRtidzgzwgBG/ZoIts+RlwcwfBfx8qWUG66d8g
	 5hyhXvfyGo3d4KQ2d0Thd8+3X4ByWLEVTZa/noSpTCioIqL1Zu2sylZY/F5woRN6blAQP
	 0t6OwNxiEywGnrqPbiJaTxOSNqX5NNucjRg3t2nLjNc7CdPH9nrXZqjPizcaOz9K5EoEw
	 geffup6VOlNzAbEM2737iOA3MFl+A8PDbzfodJ7dGaBqH/6YLd8hJw1s7H547xoBEFx2v
	 K9LOpKNi1+6JWkFbDLfnOExpIf5GD4Dr/VbiGI8NhMxTPaGaHVc1t2AsrnQYZyt6eyA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798799345;
	bh=irG2pN/003DOjlBPcY6984GarqJWSOu0Cl5rzTLAuzs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O7loei4+XYuabgF9wohGu/LIomnkLQIZlg2G4RSB7y2QkeSIsEYYScywnn+vGAMkC
	 SjlFCP6FFS6WKHUAaYTVuIJ/8XBiZjNxA9B6cYcGDEQZvi8zme8NZkk6PG9BoMiNuE
	 icGqVpqi+JXKIfVSIeWAnuFyeliFPoV2/W2+ew6HfEA7uk3ffS2OFK20JLogzxUFkr
	 xDtuhSSjCT0X7Yt3Iu0vxCC+muOU2Wt+zMjS8/vUc/DNL9vEMZEeIYXGmfEYP6pXQs
	 j83XbHT/vXQy89MPlM2veeyqo38qa/iDFWKorgg9Fm3qHDx8ImrK+ncjfBQAr78Ong
	 VyBH2+/xhZBzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBEB880BD2;
	Fri,  1 Jan 2027 10:29:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 83D8DE2E
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:29:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7569760877
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:29:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hiRahgZtNb1N for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 10:29:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1821A607ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=HhnRGCB5
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1821A607ED
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798799337;
 bh=4biyol07hNNoBD5E1f+TpyPHlNkQ3KW0ayHWMSfl1y8=;
 h=From:To:Cc:Subject:Date:From;
 b=HhnRGCB5R9G5x7/v5wbJWdUptptxCMKr0h6jc9bSN+CpAHuH354Hvntdig2VawRIL
 GfT3ltAHtRIZX0WaYkBnB4Zg/CSK7v+yKC0ob6IEkYey+4W/uN0i5iYajXbKW25e0/
 g0yLAH8yPDGqg/8Hssm1WQXTwHW+nov0COeX7whCv7mLaokIWO4WO6RJrIAmccEJUc
 MBbA8fgy0bHBX19QBRkA5J1AFQuoXAqrWxEGhCh95YlK/up65sbg0DZqdmoIq5xJxb
 Oc8zrH+R8Y2u6D46LF8fBGjAWF5HlYL/CkwwXJ4Kv4fsih81U/fo9JbLTMcXBZiMr0
 TeuiQqP6buLJA==
X-KAS-Sym: v3:f51bdf72230551df:JFQdWxibjfffMaeSZm3Yp1B6ntdi7G/nHxaxIWnBr3uxR
 wV14GOh33FQ+/YoL0LWiWNA5O1LcXBQPXghF96afsOs6S2Wp0jRofkAfd9IlvGU7Nh/kIp5KCpt
 Yq4BiM+2KLXEQJLSNhFkm+F3Gngy0OIhEXtiSmkuk1kKcIi3gQ0vknihl/TF2y6zVSJleJZmEUd
 0CClf6zMOsCKNKCEsZkLMNHGT8kd2Y0ZyRB8aGtJ+K/WcCuv1Mer5dKr4Awzb+Knbe2nffMbfbG
 nSjLuRmQtdU3wziezcG1gu7c7SxKefVHSijo/cETNmoRLvl48gFE6jeTwdlbCiu+d219dDvQ==:
 CebTZYg/fdIMeL11GVm2gQGc7QYX1I222e5iXpYtKafIiVV0OVMyZtPogwDAZwFLOubqcFIDtcR
 nNjNC1Uwm8R62jiJX4fjO22xAffHP7UGISQf6Hi+W3sLEhRPxlnF7X+Ci1x+gZXT8Xn/C6sDX8U
 Py81dQx9OT6S+mrHVuLo9RW17X5K3PbJi4MBY9ZlDLa6HUQsZIJxFj3BP4iQkFjLh+yUCGUb4Kq
 /ZIiujUMjALLsAoVbgxTN2CVydrLMyH+KP0GwH73sftpHTBDhGTv0QSj3nnp4wbxhHcus+qFH46
 K79XqQINH7UkR1K8LSX2Jdg3hwKnpP3X4v+3BGBOuGp+/MGzt+HoM/jWxQIcBwC5Tv4KIqfP7Fs
 D2VmdwlH5/mNoUGITbelgpVYJr97elvtN405gkC0pCcjaxeXRpClXibsIOED86Eqw0C4COdhhMH
 SdyX/7344GohOWevDDgmO4K8WEcRM2qxpSu7FsrJWNujE02Z6Q31qichLvE86zrqHV634cANDwV
 1K2BgiYQ0yGC4coQ/dTGgoqz8e8Hz0FgO4gTczgt/WB/yrvXmkA/UQI83Mayky7TFlmEsSeINkT
 ZkETg3iyFjForTsKdaAVR9OwKKYs6LB+0qmDdVQ+KmGIKEpZpCGsebZVhrTkR7JjivyPS5Ke/qX
 hacj3SslhYg==
Received: from fli4l.lan.fli4l (p5b3a0c84.dip0.t-ipconnect.de [91.58.12.132])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 29248A4C30F3;
 Fri,  1 Jan 2027 11:28:57 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:50416)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjZsW-000000007vj-0qc9;
 Fri, 01 Jan 2027 11:28:56 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>
Date: Fri,  1 Jan 2027 11:28:56 +0100
Message-ID: <20270101102856.3083123-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/{rust,
 rust-bin}: bump version to 1.101.0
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://blog.rust-lang.org/2026/12/24/Rust-1.101.0/

Removed patch which is included in this release.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/d165e5cb4e246ea24cf544cf5f6bcd9c5f1403c4

 package/rust-bin/rust-bin.hash                | 132 +++++++++---------
 package/rust-bin/rust-bin.mk                  |   2 +-
 ...p-unused-dependency-lint-expectation.patch |  50 -------
 package/rust/rust.hash                        |   4 +-
 package/rust/rust.mk                          |   2 +-
 5 files changed, 70 insertions(+), 120 deletions(-)
 delete mode 100644 package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch

diff --git a/package/rust-bin/rust-bin.hash b/package/rust-bin/rust-bin.hash
index d6ce8961f7..1400a61250 100644
--- a/package/rust-bin/rust-bin.hash
+++ b/package/rust-bin/rust-bin.hash
@@ -1,72 +1,72 @@
 # Generated with utils/update-rust
 # Do not edit manually
 
-# From https://static.rust-lang.org/dist/rust-1.100.1-aarch64-unknown-linux-gnu.tar.xz.sha256
-sha256  480fe52727ce7372f0b2597c24e462bb3f25d1dc534a05c3e003cf7254e69153  rust-1.100.1-aarch64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-i686-unknown-linux-gnu.tar.xz.sha256
-sha256  fef1da313a62075dc00e4302a278c2655ca56b248e7e2c0859b062e7a12f7fea  rust-1.100.1-i686-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-powerpc-unknown-linux-gnu.tar.xz.sha256
-sha256  e2d976819a5c8f9bec0032dfd588bad15cce08d3a9b4060b04fcfa30447f156d  rust-1.100.1-powerpc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-powerpc64-unknown-linux-gnu.tar.xz.sha256
-sha256  3b904fcb41c131f73c6e51df2d73c8a97a674b78571a32bc4e7c1eb8a31efa19  rust-1.100.1-powerpc64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz.sha256
-sha256  a9abc11f5bcfa820ab1e37ff0adc851e6ae146d307807d765c877945c3d1a47d  rust-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz.sha256
-sha256  ab968dbf14d353ae12646657ca480214c58f9cd6934f4668be5f5f7dae465291  rust-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-s390x-unknown-linux-gnu.tar.xz.sha256
-sha256  44a605516042e7dfb329c0b8b37d6c7e94fd5bdcebd3be8422781782ed617a90  rust-1.100.1-s390x-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-1.100.1-x86_64-unknown-linux-gnu.tar.xz.sha256
-sha256  cf0d1dc00dbccc0bc63ec0bdb3da8bafe3e969cb3fbfa36dc5e6205467a50fea  rust-1.100.1-x86_64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-aarch64-unknown-linux-gnu.tar.xz.sha256
-sha256  0d3133492cb063e54073458f05dc59d7ec05a944f6942f47854b6aef74b6ec26  rust-std-1.100.1-aarch64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-aarch64-unknown-linux-musl.tar.xz.sha256
-sha256  af15016b12ee0e63c54c6142c4dd141a6cdbd98cba2ccecbc1e1ab22eadc7353  rust-std-1.100.1-aarch64-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-gnueabi.tar.xz.sha256
-sha256  0a03c398578588b88a7dcc1099f81f2e98430f045c602350f11f536c27338d89  rust-std-1.100.1-arm-unknown-linux-gnueabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-gnueabihf.tar.xz.sha256
-sha256  e7cbc8629261e5117d395c9c7421d4b988c01786a989d1e7ca9f076c3cf55292  rust-std-1.100.1-arm-unknown-linux-gnueabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-musleabi.tar.xz.sha256
-sha256  029f894245df1af1747f174cc5a037e2892873350cd39eb393b8b564f4c31cdd  rust-std-1.100.1-arm-unknown-linux-musleabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-arm-unknown-linux-musleabihf.tar.xz.sha256
-sha256  ad067f49ea93c591804066de31870bf07afe60e6404512b237c54f0729249b82  rust-std-1.100.1-arm-unknown-linux-musleabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv5te-unknown-linux-gnueabi.tar.xz.sha256
-sha256  ab84b9b21aed0cf48c72971a8cac6a09ecc8196d445d0cb129acdf57da7ba2bb  rust-std-1.100.1-armv5te-unknown-linux-gnueabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv5te-unknown-linux-musleabi.tar.xz.sha256
-sha256  16d0a80c0d2c2cb31823b6e3e5958b705dc1c66bb5f5a145c96cbede2e074774  rust-std-1.100.1-armv5te-unknown-linux-musleabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-gnueabi.tar.xz.sha256
-sha256  6a2583811d76e1d4e4e3feacf79a3988353be5097e4e62b64d49a2fa406d9e1e  rust-std-1.100.1-armv7-unknown-linux-gnueabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-gnueabihf.tar.xz.sha256
-sha256  2b5b51b72e43eba1bcffd54e7dd1a2942309a9df41cdaa0966ed4ddafd45bdc9  rust-std-1.100.1-armv7-unknown-linux-gnueabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-musleabi.tar.xz.sha256
-sha256  8d858a52d6d42daec32b21eb5f65c06eb2490d9841a21a3eafb8d1c73d9fd9d8  rust-std-1.100.1-armv7-unknown-linux-musleabi.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-armv7-unknown-linux-musleabihf.tar.xz.sha256
-sha256  98c1d4a30cbb764d30b1448b91eb2238d66cbecf2574a5674af749212f8972f9  rust-std-1.100.1-armv7-unknown-linux-musleabihf.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-i586-unknown-linux-gnu.tar.xz.sha256
-sha256  bc552060f395324d5d63c3c2913d39d9d78cd81ccfdbe0d44f1dbcf7dce6f34f  rust-std-1.100.1-i586-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-i586-unknown-linux-musl.tar.xz.sha256
-sha256  137e2bd7cc4665fe09d4cc67b96fdf6d51cab6b1695c326eefe95c11239f1ed3  rust-std-1.100.1-i586-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-i686-unknown-linux-gnu.tar.xz.sha256
-sha256  886ccdf09509dfed05f40ec33eba7864a1a4a7c97d4a33ae57e5212d64c13b31  rust-std-1.100.1-i686-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-i686-unknown-linux-musl.tar.xz.sha256
-sha256  441c229b2c47e2dfdc2559474e675f313e5813b1606d37278266e9cd45d0cbce  rust-std-1.100.1-i686-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-powerpc-unknown-linux-gnu.tar.xz.sha256
-sha256  b8cbdc439b3827605fd4ef544167cc72bb00cfd90df2be4033852800eca87801  rust-std-1.100.1-powerpc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-powerpc64-unknown-linux-gnu.tar.xz.sha256
-sha256  0d46d541aad5b9b56fcb3d5b2e250fdb282b680ec08ac083f123354cb55cc884  rust-std-1.100.1-powerpc64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz.sha256
-sha256  2f6b1e03bca8c5c4c5c59de37c626365fedbd904508f8ed74e0ff230bb5248ea  rust-std-1.100.1-powerpc64le-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz.sha256
-sha256  e4f3c7fcada558ca31d80aed742affe7da8d03780007a1537f18f2c74decfa28  rust-std-1.100.1-riscv64gc-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-riscv64gc-unknown-linux-musl.tar.xz.sha256
-sha256  0748605822f887827b6f8ff1dd52af841d9ace2f196b5216fb234f10cdb28189  rust-std-1.100.1-riscv64gc-unknown-linux-musl.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-s390x-unknown-linux-gnu.tar.xz.sha256
-sha256  07a795315cbd163f50a9bcf2af8f3370e85a736db281481207552b63a30f0c5e  rust-std-1.100.1-s390x-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-sparc64-unknown-linux-gnu.tar.xz.sha256
-sha256  e08108805c1140e17142baa356b7d25c3e57129eba79ab246c1534bd0f40236d  rust-std-1.100.1-sparc64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-x86_64-unknown-linux-gnu.tar.xz.sha256
-sha256  27c6ff8ce7d6a968dc98c74e0c214a92a1e7b61d7c2b027189040bc649a4bdc1  rust-std-1.100.1-x86_64-unknown-linux-gnu.tar.xz
-# From https://static.rust-lang.org/dist/rust-std-1.100.1-x86_64-unknown-linux-musl.tar.xz.sha256
-sha256  077a34ee391534782ff4b33e7d47f9517f694b92ae7c60e2a8526cce043da8ad  rust-std-1.100.1-x86_64-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-aarch64-unknown-linux-gnu.tar.xz.sha256
+sha256  e220bb96590b2916669dc431dda267366907fdedfc5a9e6877cf47cb70e93d17  rust-1.101.0-aarch64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-i686-unknown-linux-gnu.tar.xz.sha256
+sha256  a36722e1d8e73a7fbe7ace5cf93f42541d990ca21c455613b5d3c1ae8548bdb5  rust-1.101.0-i686-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-powerpc-unknown-linux-gnu.tar.xz.sha256
+sha256  e3fd5c0638e29fafdf1796624bb093e55d48c692760558bac49dc5275270e29c  rust-1.101.0-powerpc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-powerpc64-unknown-linux-gnu.tar.xz.sha256
+sha256  35d051e7ed383b5c963154517677e9f7073ef8a482a28385d1550c36f5d00f2d  rust-1.101.0-powerpc64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-powerpc64le-unknown-linux-gnu.tar.xz.sha256
+sha256  05e2b9084a0e1770eafde86f7a6e410bde38a6274d927d4d90f9625993cbea5e  rust-1.101.0-powerpc64le-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-riscv64gc-unknown-linux-gnu.tar.xz.sha256
+sha256  9a6bc3f70af56ee4b893cf57bab528cacb8060320f92d629415c02d780a514bb  rust-1.101.0-riscv64gc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-s390x-unknown-linux-gnu.tar.xz.sha256
+sha256  15732d97b91a7cb93b04fb8dd1d94c8912afbf41e178625ab5952d532216f2ed  rust-1.101.0-s390x-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-1.101.0-x86_64-unknown-linux-gnu.tar.xz.sha256
+sha256  1ca5a637c974ee38f38baf6d2bc697d87dc9c221579982d00b44a179f67a8858  rust-1.101.0-x86_64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-aarch64-unknown-linux-gnu.tar.xz.sha256
+sha256  dab6c2ead08407a4c2ab2b28939811caa30d52d5119ef514f38cbef621748926  rust-std-1.101.0-aarch64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-aarch64-unknown-linux-musl.tar.xz.sha256
+sha256  3202ef1435128e17bfea24abbd542467c1028b9769682b9868f0142b37c85b74  rust-std-1.101.0-aarch64-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-arm-unknown-linux-gnueabi.tar.xz.sha256
+sha256  66a14350b0f41ca352bd5949eddd65e35051cd5ec59e8f44a4e387b06cd86e9b  rust-std-1.101.0-arm-unknown-linux-gnueabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-arm-unknown-linux-gnueabihf.tar.xz.sha256
+sha256  0804528ab76ffffdfa181ec6dbcd353392a592a336986bcb03335e4bbe319be6  rust-std-1.101.0-arm-unknown-linux-gnueabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-arm-unknown-linux-musleabi.tar.xz.sha256
+sha256  373e4ac4fb880bbcd1872c55a5db876fc17fa6ca64127684d7909049fe38b782  rust-std-1.101.0-arm-unknown-linux-musleabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-arm-unknown-linux-musleabihf.tar.xz.sha256
+sha256  0328b9a1809e72f0d05c652509ec5460b425bb74a8b8cd69335eb7c408584562  rust-std-1.101.0-arm-unknown-linux-musleabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-armv5te-unknown-linux-gnueabi.tar.xz.sha256
+sha256  c581e7d7f6daee43c1d918e3007e1a6ed09b1cc76da29d83504c2faaf4f045b1  rust-std-1.101.0-armv5te-unknown-linux-gnueabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-armv5te-unknown-linux-musleabi.tar.xz.sha256
+sha256  7b9abfcdbbdb1f96c16fb3a137252cfe567974afb0a8af421beb2a96b423978d  rust-std-1.101.0-armv5te-unknown-linux-musleabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-armv7-unknown-linux-gnueabi.tar.xz.sha256
+sha256  b6f521b4f47dc4f08877ebd9faed51c4261be2abc9dcf0e335e205c088eddc85  rust-std-1.101.0-armv7-unknown-linux-gnueabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-armv7-unknown-linux-gnueabihf.tar.xz.sha256
+sha256  03009de48e0348827985e646e6431ee2e6441c2504ea962ec557e2df2c770fcb  rust-std-1.101.0-armv7-unknown-linux-gnueabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-armv7-unknown-linux-musleabi.tar.xz.sha256
+sha256  1bcc90b3afdf9569a55dc231640f72d8a253f4a11812116078ba963f63d7c31d  rust-std-1.101.0-armv7-unknown-linux-musleabi.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-armv7-unknown-linux-musleabihf.tar.xz.sha256
+sha256  8cac222ff468cd43df0e040cefe00535fb726f504a491399d27fde6e98befddb  rust-std-1.101.0-armv7-unknown-linux-musleabihf.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-i586-unknown-linux-gnu.tar.xz.sha256
+sha256  e0c4c022ebc536b4697f76960f4ca646973d723b7ca8b13bf358d3cac046c177  rust-std-1.101.0-i586-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-i586-unknown-linux-musl.tar.xz.sha256
+sha256  0b6da593fea9a09932c111061ee1f564ee4860fd3a5c61a7225c3ed6295f08a7  rust-std-1.101.0-i586-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-i686-unknown-linux-gnu.tar.xz.sha256
+sha256  fd094a7fb8aab2863cf903d90095118e1f3243068c433d8f50bd4a6fce82e70a  rust-std-1.101.0-i686-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-i686-unknown-linux-musl.tar.xz.sha256
+sha256  87e22aa01c1067c220fed816f563b6911dddc7fe90172cedf3180a9bd60d8017  rust-std-1.101.0-i686-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-powerpc-unknown-linux-gnu.tar.xz.sha256
+sha256  d5ae9622d492d6d09dd753fe592e89e018e87f23792226dc9bc6d2516a05978f  rust-std-1.101.0-powerpc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-powerpc64-unknown-linux-gnu.tar.xz.sha256
+sha256  b41a9415c341f275498059327a0bf0b564275b9f0fc2249a83a9de70acd165af  rust-std-1.101.0-powerpc64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-powerpc64le-unknown-linux-gnu.tar.xz.sha256
+sha256  537a9c934d2f86ad41f9fd7f9434da6f6e0cdf6729385b6fd85bdddef90626e8  rust-std-1.101.0-powerpc64le-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-riscv64gc-unknown-linux-gnu.tar.xz.sha256
+sha256  3972a26a1dd3ea7dff17b2844455823a6da573ee5f3a8bb3afdf6fd574ce5d65  rust-std-1.101.0-riscv64gc-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-riscv64gc-unknown-linux-musl.tar.xz.sha256
+sha256  4db9a82a53ea8b987bfad1bf91c33b394d7e64b25e9666daf1e3da65e04ebacf  rust-std-1.101.0-riscv64gc-unknown-linux-musl.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-s390x-unknown-linux-gnu.tar.xz.sha256
+sha256  6b3cecae825e05ce6265f219b6d809ac2a6a9696fbaa34e8539f3989fff646b0  rust-std-1.101.0-s390x-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-sparc64-unknown-linux-gnu.tar.xz.sha256
+sha256  6db52a21ba7ddfe8db8aa5ceaae130150555be68a441d44a137ff34a2f651714  rust-std-1.101.0-sparc64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-x86_64-unknown-linux-gnu.tar.xz.sha256
+sha256  6114df92459b012144a6cdefd7779549344a115cb145d55541a51cba7719b3b4  rust-std-1.101.0-x86_64-unknown-linux-gnu.tar.xz
+# From https://static.rust-lang.org/dist/rust-std-1.101.0-x86_64-unknown-linux-musl.tar.xz.sha256
+sha256  51845309afbdfe1f5b4139f82c9843ad848ad3f909a54feb7ed5f5d28f60d368  rust-std-1.101.0-x86_64-unknown-linux-musl.tar.xz
 # Locally generated
 sha256  62c7a1e35f56406896d7aa7ca52d0cc0d272ac022b5d2796e7d6905db8a3636a  LICENSE-APACHE
 sha256  b71bd43a069ca0641a9ecfe585ca7b3c53b5cc1608f8b68321168698e28b5ea1  LICENSE-MIT
diff --git a/package/rust-bin/rust-bin.mk b/package/rust-bin/rust-bin.mk
index 892e696e53..214675991c 100644
--- a/package/rust-bin/rust-bin.mk
+++ b/package/rust-bin/rust-bin.mk
@@ -6,7 +6,7 @@
 
 # When updating this version, check whether support/download/cargo-post-process
 # still generates the same archives.
-RUST_BIN_VERSION = 1.100.1
+RUST_BIN_VERSION = 1.101.0
 RUST_BIN_SITE = https://static.rust-lang.org/dist
 RUST_BIN_LICENSE = Apache-2.0 or MIT
 RUST_BIN_LICENSE_FILES = LICENSE-APACHE LICENSE-MIT
diff --git a/package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch b/package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch
deleted file mode 100644
index bbe1ec2281..0000000000
--- a/package/rust/0001-rustc-main-drop-unused-dependency-lint-expectation.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 67ae82bb57903f3ee1b7eff3a0523309dfd1c600 Mon Sep 17 00:00:00 2001
-From: Mark Rousskov <mark.simulacrum@gmail.com>
-Date: Tue, 29 Sep 2026 08:13:20 -0400
-Subject: [PATCH] fix unused dependency lints in rustc-main and sysroot
-
-Cargo 1.100 collects unused externs as JSON. This leaves rustc-main's
-expectation for unused_crate_dependencies unfulfilled because rustc
-emits no diagnostic for that lint.
-
-The sysroot crate is intentionally empty. It declares proc_macro and
-test to include them in the sysroot, so Cargo reports both as unused.
-Bootstrap sets Cargo's build.warnings to "deny", making either warning
-fatal.
-
-Backport the rustc-main and sysroot hunks from upstream. Drop the stale
-expectation in rustc-main and allow cargo::unused_dependencies in the
-sysroot manifest.
-
-Upstream: https://github.com/rust-lang/rust/commit/daa24324904fa6aa460a22de733068c8dcb0323d
-Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>
----
- compiler/rustc/src/main.rs | 2 --
- library/sysroot/Cargo.toml | 5 +++++
- 2 files changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/compiler/rustc/src/main.rs b/compiler/rustc/src/main.rs
-index 17f768f6dc54a..6609a19fa9e34 100644
---- a/compiler/rustc/src/main.rs
-+++ b/compiler/rustc/src/main.rs
-@@ -1,7 +1,5 @@
- // We need this feature as it changes `dylib` linking behavior and allows us to link to `rustc_driver`.
- #![feature(rustc_private)]
--// Several crates are depended upon but unused so that they are present in the sysroot
--#![expect(unused_crate_dependencies)]
-
- use std::process::ExitCode;
-
-diff --git a/library/sysroot/Cargo.toml b/library/sysroot/Cargo.toml
-index 10562389d62d3..cef5532857b5e 100644
---- a/library/sysroot/Cargo.toml
-+++ b/library/sysroot/Cargo.toml
-@@ -32,3 +32,8 @@ optimize_for_size = ["std/optimize_for_size"]
- panic-unwind = ["std/panic-unwind"]
- profiler = ["dep:profiler_builtins"]
- windows_raw_dylib = ["std/windows_raw_dylib"]
-+
-+[lints.cargo]
-+# We expect some of these dependencies to not actually be used since this is
-+# just an aggregator crate.
-+unused_dependencies = "allow"
diff --git a/package/rust/rust.hash b/package/rust/rust.hash
index 283fc4ab5c..71993a9f96 100644
--- a/package/rust/rust.hash
+++ b/package/rust/rust.hash
@@ -1,8 +1,8 @@
 # Generated with utils/update-rust
 # Do not edit manually
 
-# From https://static.rust-lang.org/dist/rustc-1.100.1-src.tar.xz.sha256
-sha256  0478d9d8c0e462dfc51bc277c77dab80de8f93d83a39ad8f258bf92e6678a5ad  rustc-1.100.1-src.tar.xz
+# From https://static.rust-lang.org/dist/rustc-1.101.0-src.tar.xz.sha256
+sha256  cbf1722005834f9a35d2154c8030a20a948da03c5299d6aa33dbca82ea43a04a  rustc-1.101.0-src.tar.xz
 # Locally generated
 sha256  62c7a1e35f56406896d7aa7ca52d0cc0d272ac022b5d2796e7d6905db8a3636a  LICENSE-APACHE
 sha256  b71bd43a069ca0641a9ecfe585ca7b3c53b5cc1608f8b68321168698e28b5ea1  LICENSE-MIT
diff --git a/package/rust/rust.mk b/package/rust/rust.mk
index 3516806fd9..88ef1e2d73 100644
--- a/package/rust/rust.mk
+++ b/package/rust/rust.mk
@@ -6,7 +6,7 @@
 
 # When updating this version, check whether support/download/cargo-post-process
 # still generates the same archives.
-RUST_VERSION = 1.100.1
+RUST_VERSION = 1.101.0
 RUST_SOURCE = rustc-$(RUST_VERSION)-src.tar.xz
 RUST_SITE = https://static.rust-lang.org/dist
 RUST_LICENSE = Apache-2.0 or MIT
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
