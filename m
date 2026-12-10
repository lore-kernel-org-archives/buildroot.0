Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0437F606A680
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BmwDlhhs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgVMK4+M
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D58A081FCC;
	Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6EVsezK0FNQE; Thu, 10 Dec 2026 22:39:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE16181FEB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942387;
	b=GDrF0ZrSDEYVR5pPzxdjhj193E7P9i9XzUCVjdngeKEFVOo0XDW4mvCHVyKk0y+DlSif
	 Jm8Vwtxe+n1zKSRoxg8s0FAi463uq6wu0jH+BMktnq4H4+21AVzIDluY4/CLWpfXMmOJm
	 3K6qr2nkMypcdHx7BDmDU1wtRlmmZA7UJ4QcD+TGDzEu1fVbAgYFTz/auR30zAyMZaNRf
	 SXXY0M3LV3LVZU/VcbTajnRrpNoktEUECzPrU4NJnIKR9qc1kPZ3isomgvcvOIj2loJXz
	 hXIiKsTn+yLS4PwteQ4NxDU1ozdkBgkneMRQf9egcv2SveYVybXA5BLlLXPICkHBcbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942387;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=DA2/S8PtsyGLpzx3weJd+bGsbN6SDDimzYgDQ6bSmn8=;
	b=hEGVD6qLkQgAmYJjzYumpTKclR1XYsoj4meQZlzWIW2KJJAosHhS4C89mDoKn/zzlgNT
	 vMDfDm1bcP4EgA93VQGsvSebnDKD+augJh0+YlcPeuD3+dy+cRfQh2iBb1f9VjDd5WVtx
	 AXL+rBQJwtBLmjHREa5n8mK5zBBnw3WH5qB1RnSz5RqQLQeRABP9wAJQEl5gkDpBPXulK
	 GorZsCXE6/SOoI0Q2NpmJ3Juynb0pI0X06yPdYw7TT/diABrp3HoyHFCpKIpZOTqhUHLr
	 rxowUpertAcnYnnP0Oq5vx26x7QrNQoTzv0PM6dsL6Z9lXqTBChNBSNwv8NAVxiaiYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942387;
	bh=DA2/S8PtsyGLpzx3weJd+bGsbN6SDDimzYgDQ6bSmn8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=BmwDlhhsSBg9t3592suNxXQAntdyJaz5r2Q1ecB8TzVynHGqKV43PqYMr1Z/ecire
	 zUZqCaH2v1SWj9YXf5b5aYw6AoldAAvy9RlmYase1CO6W/7tJdqxuE/nCCkdgrrVb9
	 77GgwlztRbUp4Cb30l1fExepMut8KRow0LjObqBW4i2ACBjIaio89yBUUxDla9TIhx
	 hErxnRUOeHnxjFVNU75p6L16dpQT99YtYjAjEWRV6I97GI80VU8QdJTjYOug4eC4sl
	 l8GM/ltxj+rqBLu0A9E3oDoBd13AJdWpPp7190JTjy2LiVLdohpr0CMLWZKLGO+48F
	 X0pt1axqYwHEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE16181FEB;
	Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0294F364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DAB2440664
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tJwDFCGlZOxE for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 895C940149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=vgVMK4+M
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 895C940149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:35 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-844a8bf7e25so39295a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942374; x=1797547174; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xl42ta8uLhLcECOgWNG1bCjQaYoOxbr5jmhGT2VMoB0=;
 b=vgVMK4+MuRu4s7BONIonwsDO/JBwD9xcpO9i2FKMT9VRzbOwAH6vRS9l7IloYesJtH
 hjRBwJ9j2pqOHCk+6oRVg68FNNKjJLldKxaR7y+f9k0wygrMhNkUMhWyWDOY2zi0zCvn
 mx2DqUXyhOXSjq6q+kQUNgDbLzQKN1+6405U/lFVAxIPURQ1Q0XLugvmn5s6I4h0hTMY
 1S6WnnbbJz0oj82cGsTpDr8Mc2wRD9gQs6KXoH3cyquNgi9oO1kGVfrcYbUNnnJlK8PC
 N44p0xgpy7coSHYxvaBeuy68joa9g2g54+c0UXQ8cmzknKw1qvL4KwtuZp8DG4L4rhLa
 BDdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942374; x=1797547174;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xl42ta8uLhLcECOgWNG1bCjQaYoOxbr5jmhGT2VMoB0=;
 b=w7mZQj6f5IvHyEKkrxhU5TgXU9YgbbBEKNT5yUjiM6DszB/uVfj+Dv6QHA8ivdVXP6
 ecz0qCMc7uGDX6DsR68xvFSJOL9gmY8oUw2MNQD+P+xLCdlwN8HY8w/50+fElr78tyC8
 GIMvOQD2MM3hf/DZMIibWcr7DOM46Hh/SBFhSXRsrMhQZtAppVt/nB02bfmKuqNIkmCq
 ZPFUjTWP7QwgsOYgBn49HQG09fVGbNmXFmVpWHq1OkHRGcpwHOsY1E2lDS6PLmYgSIUL
 dvqj75v/HFzkZMPLOSi/3ljjP+32RIoFdFc3I09c2nglSjDEjaqXxfd/fyAtNjW6pESD
 60Gg==
X-Gm-Message-State: APuU4Z/HbwozCnXtH7Oj9YDp7y2hlpalvK+QMU34rE6T5xU1Ea6Xsr46
 26fFsNZlsKIRmOS0UYdTrGGwpkkw52p08ca/2sibF8xBVsaZUkpLC/IbW4dcNdc8ViQ=
X-Gm-Gg: AZFdTZezDyou8qBWSvh838UPxOmSg/d3xZvXb2nKSnNfeoXkyMr6ITtzF7UEN0pYtgG
 oQu1IFA3jE1GlZnCb+GtRrw5anxykHLSRFg7YWU5/o9N6eNxX0ae2B1Bklrod2m0cYMUZevxMs2
 NSj18KsIdP6FvKAjqLWMVfoJtETT5hThLW3lCMtQFwdNm54AeuHgyeae081b/Tmn3kobdgqX0Gb
 QbJn8A4tgFDvzHyg19aRKuD5AwO2Myy5q9GyJCXDAWUSpS35bA93mvgLNslMvPwtWwt8G6ZqeaS
 n3ZPW69JPfVAgbzQum29KMSO0UsABHOf++mPhmYhy3JWBp/O8Q0VPmZTaEz2G1/TEW3cYjJfp+9
 PIHZMe5p3B2zgoTU6itZD41pHu8gtVnKTUuUeOacsPxNMIT351rNv2UHqXgxR7K3xFYk2MKfsu3
 IsthzXX+Y3I3gRaxV7IiVfIJeOH/dQcoJzxG+RQk02R5fenZYVBblPS9ZSGF6CSzBRYugcu81Um
 +4mB06RciNR32Ax0JyPHF4lO4LqCRZrvoAVVsu6IiczKgJGTuFgBwMAgF27iLiYS2zY40Lv5XJO
 KFDtQmo0upNyUVpn/PJY78beW2q9z/R08Eak/whS19Np6WtaprpZPFPPxgJjRnjFYNp6t5e7FNr
 GBH7rLrA4Pv3Easx0pTuJNmXNjRnflHD3sRvg0EaU/e5ADcknH43jRg54MFxhuY9MDcSYx3ur9g
 5nPzAbFhNzVLIttLkLXruh1u160vEQpBDOsw3qmdqKbvhNWTxhxyESfpZYrvUDw9Jn6lNy3gUCu
 UlLP4/FI1JxG1RnfL2IWJKGDBkq4BVtZBKdhHmvIOTs7g==
X-Received: by 2002:a05:6830:b13:b0:864:3093:d7e6 with SMTP id
 46e09a7af769-8645bf214bcmr1104756a34.5.1796942374513; 
 Thu, 10 Dec 2026 14:39:34 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:49 -0700
Message-ID: <20261210223840.3536640-35-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-termcolor: bump to version 3.4.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-termcolor/python-termcolor.hash | 4 ++--
 package/python-termcolor/python-termcolor.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-termcolor/python-termcolor.hash b/package/python-termcolor/python-termcolor.hash
index 725bbdfe2c..b7a03b114e 100644
--- a/package/python-termcolor/python-termcolor.hash
+++ b/package/python-termcolor/python-termcolor.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/termcolor/json
-md5  30b9a5ef79026a6073009f045e17f04c  termcolor-3.3.0.tar.gz
-sha256  348871ca648ec6a9a983a13ab626c0acce02f515b9e1983332b17af7979521c5  termcolor-3.3.0.tar.gz
+md5  b1c6bafaf676627af7e95c734f658720  termcolor-3.4.0.tar.gz
+sha256  06089fbd67abe6b4b3547771a2119880ddec0da03b2649c4462d2b9a94b05af5  termcolor-3.4.0.tar.gz
 # Locally computed sha256 checksums
 sha256  e79b6bd82962c1330caaa7c42278567b08667777673f8e2371a624d5715d4c0e  COPYING.txt
diff --git a/package/python-termcolor/python-termcolor.mk b/package/python-termcolor/python-termcolor.mk
index e0ec72c98b..9d55f7640a 100644
--- a/package/python-termcolor/python-termcolor.mk
+++ b/package/python-termcolor/python-termcolor.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TERMCOLOR_VERSION = 3.3.0
+PYTHON_TERMCOLOR_VERSION = 3.4.0
 PYTHON_TERMCOLOR_SOURCE = termcolor-$(PYTHON_TERMCOLOR_VERSION).tar.gz
-PYTHON_TERMCOLOR_SITE = https://files.pythonhosted.org/packages/46/79/cf31d7a93a8fdc6aa0fbb665be84426a8c5a557d9240b6239e9e11e35fc5
+PYTHON_TERMCOLOR_SITE = https://files.pythonhosted.org/packages/ec/5c/8e81131dd555c64be29dd764533d6ad6ea716416f0c8818bf11d2ab87516
 PYTHON_TERMCOLOR_SETUP_TYPE = hatch
 PYTHON_TERMCOLOR_LICENSE = MIT
 PYTHON_TERMCOLOR_LICENSE_FILES = COPYING.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
