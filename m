Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AAB606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 08:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PJxaeiXu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=PpG+iPcA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3ECEC60671;
	Sat,  5 Dec 2026 08:57:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hUQZz0k2kw1V; Sat,  5 Dec 2026 08:57:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5BD7E6061F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796461078;
	b=E86N9MSp3lWuh1WgF59QMkGNyW+1z23Sma8TSkhE6iW7af2dmSLgGEsW726FPfA+tnRy
	 +SveRp6+vQw/9E1II215OF8iS7me6k4DzCayYWz7KqnEBpeWKMNy9w7Zhlg4tjuI+v89d
	 2ayGVzOrJHvqm96eMi138Ld2E09/TM3V1B1I9Gq4lbFxzR+OZ1tKUMIiqrCdXygnmr0h/
	 bqu0UxjMbBz3OH7ndS/NLB1bbSVG039B16+ZJvxogLLbUfHn2TgmT81uLK6UkeunsF8HG
	 TmOUHwhrK+G+vNMQTkOu0t/0BDXgxFlHVlgxxqvEU5SaZaJ1uE2QKI6+chZnzMz5Ntw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796461078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NmvxZoq9N++IDVZ0hR5w1WPB+VGcmbf5FowL3ANQrFU=;
	b=AEfotNrtzekCYMaOzWEnPEjpqMv+KEQDif7ys8wWzy5Xyafdt5DFReYoqmdoYSB2doPr
	 GMXrkhon2vh/AcstCM71/+YrcdjaPFDdtZTfBjSZ/lBE4npP6NnHMhXQ/bTy1wpUTuELa
	 p+crVX/5r3oR4NAmop6b4JpQeWpKkO6jGxy9WrUCfdGIUFJgjUy63CFbwfW4ewrZF9jL0
	 DHfot25aWroJ3zAjgf1orYfEqlP8F/dWzquwXBKVoAZLhCuSg8a2Shnt6DxMM2+8n4HUN
	 zjSB55p1w/4b4uLLxYS56TADqGF/PvRUeOzM7iZujLXK0lD9crDt7pnYTAVJzHdsa1A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796461078;
	bh=NmvxZoq9N++IDVZ0hR5w1WPB+VGcmbf5FowL3ANQrFU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PJxaeiXufHrlKVw22vuJakNno/JL6lioBZqZp9OEj+g8apIbs2lsZCv2eo8RBg5pV
	 UOrVzvqYfBAcOPvBtoBOMiqCyoHlAEAb9lYTN3ZTd1YKpgqJjO3vwwmYfDTVseXHjc
	 cq+LiJsXGupruDuvE+ONs6x1z1xNwRJ/Tbxl4yAnnHQJ6JXn06VfmlcLWLV535DS1D
	 uTfmkKhoApURENuXi0NlBDnniyrW/eAy/i3XlXxif41FaDGdAb5/kUEjgso8CwoGjZ
	 GBuFVj/S/9Mf9rnU9RyeSwFBO+VSMdKU51dtABdFqruptWH4OMC6pWsPAn+hweXhdm
	 g34IiA3dzJpdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BD7E6061F;
	Sat,  5 Dec 2026 08:57:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 462C376A
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 08:57:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B25981E81
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 08:57:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01Agv2Fg7wR1 for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 08:57:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 35C5C81E74
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=PpG+iPcA
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 35C5C81E74
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 08:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796461072;
 bh=qyIa9YoWejk0svSeQ11Hc3wgPUHmuiDt+YY9J3jFSYk=;
 h=From:To:Subject:Date:From;
 b=PpG+iPcApta51gI4yNTZoGMpuuEevhe/8B0iITjwI1bmo9vlyjGBO027N12/GlgAR
 2VtQ5uwFOKsJgK6Rq25gEpA2H9JexJzNQbLo0mGtKtNjLl9YQc6BUuTeMspo4s7/9e
 oCDAe4L9W1m8RiEzx31bE28V+UyU8KTVka6E+NxC7c6pe6AsQfd4+4GfhQLOB81aYD
 ZQb5xKA76r7c//iU978mej1P3DD/qSpoTdaUoN9Z5mHnlvwSJZHa12CYZKvrEqxJMk
 pg5oZp+hdMdY3FpbadybGqy+w12oYFPEgf2McyZ6uX0sgqI/5mKhiML+xoZl5SresS
 Rinr2u/o0udsA==
X-KAS-Sym: v3:f51bdf72230551df:MZ6eItdVvxbCZD4tEOpGLwgcXW+yhGnwVhWBrYGupclSx
 B+hjv5PV1PG/OfBS/txICTafownpT2tA2hty1Gol1JU2WS0mKEtY+bTn2MfWs33YVP9Ki3IRpO9
 4eW/4py/+18NSAHVk/Kfa6jHfs1WdqHCzaK+u6nnSFo/WhdNeMU+ka1yZ/nlwVCIii2qK9Eo1/e
 V2NUKJ3sBsgpMzKVgAFjAqWK4Y45UOy1Mo0zUdraVJXanNReL7Ct7fG5Nh9iHfD9QrZN5WqP0jz
 LNTar0/cTpZxHH5/PJAVaW7HzAfl0qjJYJAgNjU6xuUy9Nai40HJPrEkbs8lxSttltA/LnEg==:
 p1vNHxu0pr69NMOpoKr4stNmkFANchCqn5nbh2GWDT87Ry1MXlsL+pMoYY5VD71GrhxyZQD6Whl
 eYrvDKgN5h5L1HO5zEpQ/9ELQnYOxpoLr68jMD6Ptj8/C2YuHmFlaY07/6rSqZKVL5DNqD+4XaM
 0OxBMk6WyhRPXIRBH4MaF4MBThGNkTpsOikajMgOScw1Bw7wjOlhojPZogo0pRloXtL/XuqVWI7
 P5DIwsEu2vXo+iKlXBHoGEMVK0J+pDuH5EnJ7dN9kWLfJhp8uoAXeYKac6j3zetFsJz37mxPxQL
 +QzXmRw2u8a7EAdXa8HCuHnQ3cN+gkR0PkAXVkaD+G9QU7pIwQklDzdheClPemLjPxdzWLk7c71
 /ghdNwDJ1Rbx7SbzmxtSdWsslWV3Eku2MAGOpoicET3muVxa1Mlwlcb5vTQgegeqiPkqT1r5Adm
 6XD4sTEESHV/UwsnjLvt2ndOqgsA0tTYVSA6pwHLNCWSQgxglFSJLz1+ZebE9YR5Us4UwWqzQAd
 yJgjrqmzgKZqNa2cmjqkbE5X6Esjf9cz/K46M6mCgy96XA8Oj6l/0wvofKUjy/ZQj1ologP1KG4
 ag==
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id BCCA0A4C58C2
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:57:52 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:46142)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZlaa-000000000Yi-0iQw
 for buildroot@buildroot.org; Sat, 05 Dec 2026 08:57:52 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  5 Dec 2026 09:57:52 +0100
Message-ID: <20261205085752.18708-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/intel-microcode: bump version to
 20261110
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

https://github.com/intel/Intel-Linux-Processor-Microcode-Data-Files/releases/tag/microcode-20261110

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/intel-microcode/intel-microcode.hash | 2 +-
 package/intel-microcode/intel-microcode.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/intel-microcode/intel-microcode.hash b/package/intel-microcode/intel-microcode.hash
index 78aa1fe4df..7c45a9d973 100644
--- a/package/intel-microcode/intel-microcode.hash
+++ b/package/intel-microcode/intel-microcode.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  0ec19023dad1e6dd0c5909174b8dff2555b91cf01671e36271a1ef36655c0cfc  intel-microcode-20260925.tar.gz
+sha256  989a5cd345808babee491da69ed80ae5741697bc87743a71d0ba611f3fd6afa5  intel-microcode-20261110.tar.gz
 sha256  03efb1491c7e899feb2665fa299363e64035e5444c1b8bc1f6ebed30de964e12  license
diff --git a/package/intel-microcode/intel-microcode.mk b/package/intel-microcode/intel-microcode.mk
index 4c16142a69..46dc28ea8f 100644
--- a/package/intel-microcode/intel-microcode.mk
+++ b/package/intel-microcode/intel-microcode.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-INTEL_MICROCODE_VERSION = 20260925
+INTEL_MICROCODE_VERSION = 20261110
 INTEL_MICROCODE_SITE = $(call github,intel,Intel-Linux-Processor-Microcode-Data-Files,microcode-$(INTEL_MICROCODE_VERSION))
 INTEL_MICROCODE_LICENSE = PROPRIETARY
 INTEL_MICROCODE_LICENSE_FILES = license
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
