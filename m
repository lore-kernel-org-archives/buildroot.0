Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C7A606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g6mVdSq1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MFfxAIHa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5133D40C38;
	Thu, 10 Dec 2026 22:39:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AaOcsDjWi5j4; Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3188740D99
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942361;
	b=nbZAYayakRdhLCiJ5Knzn7TsmqMxR+Lm4co1Vw9OSRVQUuZyvTAcVP7C1zBaORYy/9Xv
	 +1oQ2ScRqX0pzl6JGHcCqUr3VXaljRLkDcMZa6uHP6sFeUCTtyFONi9Pnm6tA6J35Cqev
	 2WdUDelM9pKLgq14wMha0L8KqThKRgEJNwwZc7wMC+SSIE3rGqFwtZ6FNRdYCJ8PaDyup
	 0OXRasumjS24V2skBXGRQ37JGUvhNQTqSQfczZ2TqMqlU53ZyqshwYIirhZLgjWBtcJN0
	 Yp0m4mQ87bo0T8Efd+E286wFZUicA7Jy4BAFNVOFjpSn5WKU7b09udbQnu++30yE3Ug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942361;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VcNBwzQigeXD6nj4mdYrjvh6vcjm2ipYOLIRyPvobMk=;
	b=BQOlxDOGuKu3+GTg35/kTul/pN8jjpk38MpNMdQ/hd0EgsQnKNHrJ2uzGI6Ocus/Zp92
	 tgMnPSIp17NpMJQDjDxpVvrd1bdgGxRmUvnbzbAMGgvxRNPuxyyg2pqr0+PJc/ohWi8pA
	 JHSQO4CBDcD0xd510REx2vNr9o79yXs2mICSTo3WYR/IMmMuFvTEmydA3WzNe6rxDKiHH
	 6IfafmEf2A8IMjQKsG0prPlHpLuJZWhsQ/O0pt3NW4uDvt3ENWy48JowNI4lMs5kIwY7D
	 Zzd4y7Ve7u9mZNrxLzuE3vzFlMi50RhGxvdcKBB4q7t16lA6xtAnuXSQPyuhmlw9kxg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942361;
	bh=VcNBwzQigeXD6nj4mdYrjvh6vcjm2ipYOLIRyPvobMk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=g6mVdSq1XYIvsXFyPq4HRym8+8U9eLWRr4v007/lDzxJbhyvzelNRmSqb1DKNXIJF
	 LfoTR5ZmjNwC67Jt4tkQnJZ4crjdrzCumSCv6DcIXTiYVd9zN22KXh/Ts/4tPh8Kg2
	 0j8TuVrib5fLv9t2Jlp2h2zjp7Y6Ep/KDq18mIcaKQgD0lg6rvDzsD2JZ9Gdto8SG3
	 Qjephp+ly3Egl5NPMdcoZjagnue7WXuA2rbpYjuhV34lLzX+cbTtK7g7VE3a+5r/oH
	 myXVDxFkQGoCOTH6nwuAa9nF+hB/LQ0VqXtlZpa/7/OKGe1TSwTOJn+lh/+9NXK+wB
	 3PuPX8myvG4Ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3188740D99;
	Thu, 10 Dec 2026 22:39:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F0010778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E1AD640658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VofntM1d6noL for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F2D1540149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=MFfxAIHa
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F2D1540149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-85a5455bd3cso235987a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942353; x=1797547153; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=34X+9T6MW9rhrCsZ8SCwb98q7+LJ2RUylUJi1uhRCV0=;
 b=MFfxAIHaWAZ9CtdIF+4Vw9Lddxg7fT6UmsgcezF8fSeQ1Rdn9DfKruAEkMHgk2rIDI
 9mWybxduUmZPECuH6hNxzlV3654tRsCCxIKsr6mzclrM8pfvfmG+d5mrcopr0jK3tiuF
 kdodPqXJZnO2PbS0hEhy/cj8BafwK5LGXobW5uf8xA4RhWqDlZvXm320bmG42HaJlcDE
 MKpxnsflVQFeFa+ZGPNkx9XRSSPBuS1SV+BcdQkXfHqFirPXFG3y5AD1x5SSyzkgLIc/
 le1lBR0pMiqrO0k3ekq386K5Mi60oMH+R6zvP2IJ1HGeecrWUCz+/44Cf4NstBxGOUcZ
 X0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942353; x=1797547153;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=34X+9T6MW9rhrCsZ8SCwb98q7+LJ2RUylUJi1uhRCV0=;
 b=QPu1vDQHXUUCmHMZS4sMzvFTek4RaBq1cIbSPKAFjUajwUpACtr1hxZVvG5FuFGLO1
 WFP+yo9TNi6oe1Lkw3IrlCRiVxZraVRl3P/vilu+//4LHXuXj1YLl+ZNywtVOPx61YO1
 iQZFKT+dWJ66W1txjL/LGt8XTOE7QlRhH8te1CcPKSGnI7CPX4/Wv1xC/Q1GCSXe346u
 nZB+q2ROLPcmiAXo4V56xka7R1eWCgBD0DnL93VG46JzD97N+wTry8ic3ixPwNFScGK5
 mRwQWNWjllnlHF6Lya0ioda4nOpXIvgD2gIEj6uwXfDnWkYo8fKbDoOc79DlRAPB9TQV
 BpYw==
X-Gm-Message-State: APuU4Z/1YetHIGE2bkiT1o32+osbwlzHUyHIvEz4HvDcEWS3/WI/tOqS
 DPzY44OfXD5WQUxXyKJAvF0PFC/9PLZ6lC3Jn0ZcBGKsZekugy0SofK3mM1MPrYCT34=
X-Gm-Gg: AZFdTZdXzyOSc2E/yosSBp5nQx16I/5mdrtZduAYwHy8ieIAlEAg3sbRVljwUh+rr8H
 Zcdn8gz7Mx/b6Rerli4sT09RoI1YOQil/EvckufcIBdx4+3g19dUK9iMkjNWmVPXA0Qe44dU+KE
 Y5Xma7kMZHuIEH+BkxeCAZjYI/S4jnMBIDuobvzwLIuPW6Qt8whyITwcLBlPmhZ+8X9xqTdnANZ
 MAuRCs067/iULTjKDJPbAcL9A2EZ8BecJ/ntaiRz0kGm3MT78T1Ym7+Lc8crwh6R69k20hqysvv
 g4MbYHz6OToJPrOgLveD8HUEPweSAxOcE6nPeAnNgXm+YNLbqumvACsnHyYp+mbsHpypCN+wEWg
 VB8kvdHEe/cppUNqKB3NaPz/29RrCB9j+xRYdm3N/Df7Vf6s5aClHidfXgQbzmnO+uqwDrVy+t3
 8R0gOS2iAglBHLxliDktuS3DdzoanACSMfPYpIijHfALfLHcR+JgXVzBtahbmQmQb9ECeFuUnQ9
 Xf7K+dF3H3zI4FsA4lOFOQFhkgiqDcig7IQm4ZCD7oNeJ1/UDuVYHX4magiPldXOosjJPpMhisH
 2fB1HL63e4Fer7Xge7RppTiSSsM3KJ3Pp/T/qqr2AN2j4R8m2tCkoyQT/rQvLuSr+MaSWtVM/RS
 6/xC8v3pd9MQSxvEmyFKVc8VWOP4ntUjmxPn+2Atl4+s18uPmoY/lpfyhxkQtlq1XIZ0GBsYVGV
 b45taFCIAMy6oTj1l8GIs63y1zgRp61ujVfghSueNR0OBlUT/uJNTFpXlNXCXGdCz8TkVDxI1cq
 axNcGSiskmXhgLqk3gqa36b
X-Received: by 2002:a05:6830:2b25:b0:862:af57:790 with SMTP id
 46e09a7af769-8645bfd8c7emr1121077a34.16.1796942352847; 
 Thu, 10 Dec 2026 14:39:12 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:35 -0700
Message-ID: <20261210223840.3536640-21-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pip: bump to version 26.3.1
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pip/python-pip.hash | 4 ++--
 package/python-pip/python-pip.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pip/python-pip.hash b/package/python-pip/python-pip.hash
index 22ca316b38..154c875d72 100644
--- a/package/python-pip/python-pip.hash
+++ b/package/python-pip/python-pip.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pip/json
-md5  329592944207f872a94cb63da2b978f0  pip-26.3.tar.gz
-sha256  6c36ae7da8695be67e3cd9f7d87919667ced53f57ce2ede75d89b5912ed2bc4c  pip-26.3.tar.gz
+md5  b63d23feb688c80021c8d1f800823d6a  pip-26.3.1.tar.gz
+sha256  ee241985dd691cdaad474d27452e5014a546fb24b174c8b6419f8b77792c6a79  pip-26.3.1.tar.gz
 # Locally computed sha256 checksums
 sha256  634300a669d49aeae65b12c6c48c924c51a4cdf3d1ff086dc3456dc8bcaa2104  LICENSE.txt
diff --git a/package/python-pip/python-pip.mk b/package/python-pip/python-pip.mk
index 5a11915ada..3df80dd4fb 100644
--- a/package/python-pip/python-pip.mk
+++ b/package/python-pip/python-pip.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PIP_VERSION = 26.3
+PYTHON_PIP_VERSION = 26.3.1
 PYTHON_PIP_SOURCE = pip-$(PYTHON_PIP_VERSION).tar.gz
-PYTHON_PIP_SITE = https://files.pythonhosted.org/packages/53/c7/f8d9e2e0e7c1ed8a22a10eeb3b5bf7860bc07d8446c7a978a882c5c8214b
+PYTHON_PIP_SITE = https://files.pythonhosted.org/packages/a0/8b/08f444d34df3d628402a0ab6ba23de930808fe69f56f4a6cd25aecbf7609
 PYTHON_PIP_SETUP_TYPE = flit
 PYTHON_PIP_LICENSE = MIT
 PYTHON_PIP_LICENSE_FILES = LICENSE.txt
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
