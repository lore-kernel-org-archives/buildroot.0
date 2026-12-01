Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5324606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bo/lXfbv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQIXYemF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 816416081A;
	Tue,  1 Dec 2026 02:02:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id chVsg3YV_F2D; Tue,  1 Dec 2026 02:02:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 769A56080B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090530;
	b=CoLpHG82KoUzVc21KwnNsuBAcUlg7gSL6TX3zCWqdi8UKrQDwbX6kIaGzHc8VjuA0Kij
	 G0Ktlyd4DW44vD3ursaZC0n2gW58nlcDnW5Y2CrvbgE6wW7CkpWO3If5vSMd4vK1Rqxkg
	 4yMfFsQw0S/xrmipdRBcAsQh4YNX6lTQlAus/TkSxGchc7GbhDHt0DyUznmt85uByDomP
	 yy4oyaFnqzaiNiVeQnijlDJKDw/Uf2+2SokszUYH8/Y9E1az0HT0qmNMfeLyT3gKD7nDR
	 1rQwj9+kcWlUSsYDCW9BdW1fFr3oJx0Kh4tZ0PKCTiMkz3fUXvISD0CAEvfpzdbo6yA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iwvMx1tUpLNE/CTDYnUtrQU6W3nL2iFt1SyITol1kYk=;
	b=bvcxgtIgTA8ZIyaQ9gVaeFDopy8Zu8KLX4QGORrtjEYrqGRlo5V3doiKoOh+dw8lhpzl
	 0zf+F94ROFsIub3jTU2nabpX4QeHGwWZPapuS9LCcWvGcn6S1l4UxmaUGvLECOCUJr8Lr
	 vSY8z2SzVJT12sowkjKs/X93jyt3ThG0yN2DUDMDBSXBzXUPGfTko8BtRu/WCzdo62dYl
	 d6yPrsDMxvVGs0uj6X28H9IhiNQWAE9mxeNCrIXryUVlq+POgcJiMr4KnBP9j122ocRZz
	 IpSo5MH9V1hrbe4ceP1XYIJqjE7dk65BGUcrVNsXv3N3r5DULkOQaPUAbuIrXK+wW9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090530;
	bh=iwvMx1tUpLNE/CTDYnUtrQU6W3nL2iFt1SyITol1kYk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Bo/lXfbvQlCa8vd/uXghh4ip5ESdkbWU1oc5nec6azOdIxjOHOR+t/IAb9d0WNk3r
	 qZFEESOVwRw0MCnJwN2hc/vxU/SumvLn1O4/RPcYbYqmks+si1aqT4L5KNH/iTyHZ8
	 8z2gANvK5XUUxtwg3Lev/gpTjB1KgoD9YJao8LjgTD9wiEbDCawAgi2UMU+aEkKDFm
	 70eV7tFGAX0DEk64QrkCkat+btlGon5kDRiZoMG0cT7k1Z0Qcd93avyFVcX6ukSHjZ
	 uoXZIYn0cl3v1S/F5aGDxwyYjAofcWi8+kyCciVXiKMNq2hJiKxuZT3BOv2a/u4tsi
	 d+3gjdkpJlqBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 769A56080B;
	Tue,  1 Dec 2026 02:02:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 91B8A325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 82D4881024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bu2hmMN9Syh0 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6139E80FA4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2f; helo=mail-oa1-x2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=BQIXYemF
Received: from mail-oa1-x2f.google.com (mail-oa1-x2f.google.com
 [IPv6:2001:4860:4864:20::2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6139E80FA4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:04 +0000 (UTC)
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-4d02cee5554so1419044fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090523; x=1796695323; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YY6NH6gIgfGA2ororXsKJJXx78UTh2wKbCyqss1USAw=;
 b=BQIXYemFi8h/DmTLAGTV5U5bBl/Toy6j7AOL2MmT3C05OjiUrrUcmm5STB3AUMRtZM
 NB0nBSda30BDdNH9o4iHlIptiBwhEVQu/wBfM7RNxKshU3I0qVlMGEuFnbKuB6yU0ynz
 URwfwI0RRGkXeUWdbjJte1L8rv5TbjJSgu8ojxg6lKZ1hPDmaOt5i1WpCzjDVo8eysc1
 C6c4zTOuSUMP5eco1LdxgM/C+MfdIrIcGTg0Age5U0JtRbGzYlOHxQA+i3oNFCtvvFS1
 MEgjecWxIVUDTnYkDDEv/5Cu/2i1K3AbULlkibWKAyiNB+Lwe8htli6v5fV46ugBVpEk
 0D0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090523; x=1796695323;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YY6NH6gIgfGA2ororXsKJJXx78UTh2wKbCyqss1USAw=;
 b=yxIletfu6OXJ9b90Co9p1j3swiSTo7K664SZMwCZi9TVcBj+88tG1KZjWkwkS2tcpM
 CoP07efS4/lowTv5zIGEQKs8ioGYoV4SIKcstsruokC3G0pmTtDM6vDX06eWL0bogL5p
 NaHLRG7EoJsPf+FQ4SelUBhz9e/2ONJGBRFiLWpfVyg2G/FvXvjQ9kAhbcDIWeRcRJz2
 pBgQxD4Xcd7uetQdDFqMmdVW4qGgJogsalqYCaCb7jYFiGI/W2FaxBb+FgPY7wrrS92R
 NUXP7Qthbgz4mRaYsrQqCvD15CQzZTUf6rmXcIQUW2tOHT85jYZhgnEF86e9mU0lnPSE
 NNog==
X-Gm-Message-State: APuU4Z88iEL2qRiriaRouULsK9k26u5OI4ZVCKJ+T807W74ZZ1/L7Uly
 3OdyRl6DW8qOF5fOHVUF9yoxsS6Cq70a9uZThEkDXNlKfZMxR0jc7lKJNm2/aVGT
X-Gm-Gg: AZFdTZd7c57zA3u/iMInuE6Wkenpq9jWuZaTt1W1FfFFk9+5Oof1DTlMKRESDe1HNa/
 z2yDEShdJrnv9di1fCtif1t2/Ig850SA8XbjUUiG8W16hOXot7DFcmQND6Yo4owbxWgCwt9ou13
 JGMe3t8SldO9EcSat6U0khHlCd55HAPHg+ouV1zXm3w56LN44oixIWjfKMqzWhNwk96hS1ETcph
 iZCsxD4m9d7PwyXvLY0rn/GPPIdDsrBXBt1mb/DRUAN823lpQIhWvtwQusuj2K1okA3JF4udZhR
 Vs6Z1XnBWzYs1DonurjgX2by0mHMDzVFzeXB8+lfgbUAPrh19ifD93mzwSL/7Q4io+mZMfyKSsL
 KNbWqv1REB4pe79XwKWRj5+1vV9hyAf0jbk9f+rH529csWmvFDswKKBQo4cWYM0Ywmv1XJx0xLZ
 IH9sF53gUTiom9YWFJt7CBiOJHLei+KpW6RWF/v3n+fznY7rRvLUVD3X0vQIcD2SAi218dKqJWT
 LzJxZql7LGiBeAK/A4pFp1IRGaTs8Eh+0AZLuB6743ze0K3Ng7PME3tB3j2qmiugL63ck3S2++X
 Y6QiT+H8j6gUi3Th1lX4+EtAxyMyNeDofwdjaR8SXs76PHlao2i2G/y7fBEg6BOXCaTgJNmQ82T
 xlVmJIwnDhAFn7AoPHikAJuFKZJkAB0lOuygctmz3cTiWLC2AbaEQhJX+x2njw2tQ/yEThEqfxR
 dTJ45z1g/jR1aw9Y3Y+xsF2Juy3SDtDj1XEHsP4x2YGzl7fFGw9mmT1mYdjg255xUND0OUGOSyH
 NyO
X-Received: by 2002:a05:6871:c8d5:b0:475:e0a7:9f2f with SMTP id
 586e51a60fabf-4bc8308c8eamr33289010fac.29.1796090523114; 
 Mon, 30 Nov 2026 18:02:03 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:53 -0700
Message-ID: <20261201020116.1873731-28-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-lxml: security bump to version
 6.2.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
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

Fix an out-of-bounds read when serializing CDATA and memory safety
issues when handling DTDs and entities in pull parsers.

https://github.com/lxml/lxml/security/advisories/GHSA-23p9-v872-36p9
https://github.com/lxml/lxml/security/advisories/GHSA-59qx-3jjv-x996
https://github.com/lxml/lxml/security/advisories/GHSA-27mw-m39x-fm32

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-lxml/python-lxml.hash | 4 ++--
 package/python-lxml/python-lxml.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-lxml/python-lxml.hash b/package/python-lxml/python-lxml.hash
index af8a9ebee6..f20ac5514c 100644
--- a/package/python-lxml/python-lxml.hash
+++ b/package/python-lxml/python-lxml.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/lxml/json
-md5  15ecfaf666e0a881667005cc96e0a343  lxml-6.1.3.tar.gz
-sha256  45222d94ddd511536f3b2f7d9deae3b2339b4ce0f075f1ca25703b07cad9dd21  lxml-6.1.3.tar.gz
+md5  94ddb67c1941d11545c93d8e2cc30aba  lxml-6.2.1.tar.gz
+sha256  6cb01e7459e7a99d0e446ef323ec4e2c50549407d606756d1ed5f3e0dc82b8c6  lxml-6.2.1.tar.gz
 # Locally computed sha256 checksums
 sha256  388fa99f3bde4447cd5a4cbb114037be026854db6cfe89e112691c1d8abdcf3c  LICENSES.txt
 sha256  69edb445c1335a8312d4c09271847e9956d84f0d9f724d125340cc3fad767b2a  doc/licenses/BSD.txt
diff --git a/package/python-lxml/python-lxml.mk b/package/python-lxml/python-lxml.mk
index bd12065d5d..042f56d718 100644
--- a/package/python-lxml/python-lxml.mk
+++ b/package/python-lxml/python-lxml.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-PYTHON_LXML_VERSION = 6.1.3
-PYTHON_LXML_SITE = https://files.pythonhosted.org/packages/23/ad/28ecd7cb894d172f3c9c80a075eeeb2017ac62e3632cee05a5f9493547eb
+PYTHON_LXML_VERSION = 6.2.1
+PYTHON_LXML_SITE = https://files.pythonhosted.org/packages/7c/b6/bf9f4746ced527642368ca56a9afe7f8c640fbf672c0f3d64d90f3d4a11f
 PYTHON_LXML_SOURCE = lxml-$(PYTHON_LXML_VERSION).tar.gz
 
 # Not including the GPL, because it is used only for the test scripts.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
