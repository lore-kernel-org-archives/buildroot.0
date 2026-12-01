Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B651B606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jduwf6Bb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWPAbxvn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 966EE810C6;
	Tue,  1 Dec 2026 02:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OzeHie4aTkTk; Tue,  1 Dec 2026 02:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9C6881092
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090574;
	b=SN1KB3THIsivnbZ4dyDmIkknoUiSwgpxx/OhtZwVcuSjwZqSkcYcuXAQ6QPvkhJNeQtB
	 9ECvU88RMu9g2YroX5TlkXtbZm+kLbAC60yljVeMLKP9X8p8Q4qc456M06cF9isZt3GEZ
	 sKo4v49FVfNryyXol406OKb/TI+535LVXNj+GFKPo6lFpEHYyvamoLCmcMpErlS7R0/eD
	 +jKnRsoBdJsjCw50I85dGnA8DQF3JI7b9qorDcrPnBq1x/KqrWcHDrjNXomHPyLE0t4qa
	 5BYdUXlGVqa5H3j979cZ6kbV064jWsIh5rhh9a9sVyAkyGxFct5qYj1OW84tiJtq2nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=xNhhixY1H/uZ+LgiaE0R+wgbhSlRqMlvi+DngZSUm7g=;
	b=VuBHju4DXiLkkWP44FOwOuyN0LXw2LXfaeslTtrKVz0eTcaqH8+TAx6lL9uOVXbIJ17E
	 oYnnBztkp1c6omMtvVM+Uf3CHSxFjFpoaBpj+VLDXHZFMwNEpy+8kqPnFWJnIwYN6/lwr
	 LJsZw//UswmlkfZPnjV4lqmpHQHIx/1+/zStKYvHOhE2riwc0nMIV1cOwNAcqguSij47B
	 O87s+1M2X/RvMBK3Du3yHnXMA0QoOthB+Wp/lKABiiLkZxvPzo3VlVdUcRWevAF3cshQT
	 qAJip+KAjuKDCNBASsAJQfje3w1lfjXSOVhqCH+DMW6Byiq+2tfnWsRGEuU912l2GVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QWPAbxvn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090574;
	bh=xNhhixY1H/uZ+LgiaE0R+wgbhSlRqMlvi+DngZSUm7g=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Jduwf6BbK80sDCsUDjBEdzBKA+v48utaAX5WEATi4BEoCKlg+uXu3JjEvDQpQQp0A
	 0lsUXTtQo/xVBR6qrOlkjoZFk7zIwn9ZpofPOLu1+BkOoJDzzSRmpTbb6a7fIJ+Bfb
	 wDOWXQRFYgiigUquuObMzuHgrk7N/601jVgghWys+Xz1d75Ze6B93WOi96SfgCzmQz
	 V3ke8jzhYXx5R+e7oHCwpn8cIFdqixiUDiPRPw/S6E/DY+H5bAXT9HdF02t4gBRZgG
	 DQUrgpygfWfylOFhy/jHCviEwblJxVUSwXtYH7to6rPul0kUmSXQaB63L6XaOozfPi
	 rOfliwKFN0kDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9C6881092;
	Tue,  1 Dec 2026 02:02:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E9DAE325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D0254810BB
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SJVsOiVcU2_o for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FBE980FAC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::33; helo=mail-oa1-x33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QWPAbxvn
Received: from mail-oa1-x33.google.com (mail-oa1-x33.google.com
 [IPv6:2001:4860:4864:20::33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6FBE980FAC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:45 +0000 (UTC)
Received: by mail-oa1-x33.google.com with SMTP id
 586e51a60fabf-4cde21f3efcso3070293fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090564; x=1796695364; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CJRr67PsR5H+dWG8TGClZd1NAVoiy5yUmfjXveQvJpk=;
 b=QWPAbxvnF+iptpBjuCRrl3PrT/C8rIzZ4avwLfNUU/sKCwQOK4OjSy2JkBVJp859DH
 K0RBsHqW8ezQ+IbyTdR6r6BCLNNNqZbzTwF2txeaWkvW5/gZMHy7ueAovOugslWgU3SW
 IKH0cJn1gi7Fm7o4NQYHlSO7nY/nC3zM1efnAy5zEDMUUfJcGpf0EOUWv2DId/HvGqiT
 YAm5rPxWH8124yob1VHvv/LFL2RLQg/M2unYm6dIGxEqdwodg9/27g2sGNSaZtccwDgp
 BdQkE8pShe0E/gRu48KPQArRSa4M4Mdhd0F/KqBLZvUXieMEcGLNm87l/KHNgITMykZD
 soUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090564; x=1796695364;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CJRr67PsR5H+dWG8TGClZd1NAVoiy5yUmfjXveQvJpk=;
 b=kY3xfSHeQ/o15zD2a8h+pomV/0teieAyafbOy78tntLVyznAq/xLM9TeZ+4PajlQ7x
 Xi2xv9pvetygdNHOfbAC9HQrRPfFQnIB5khwjTrQrNVWIr87DPl4dl65wurW3l7K3PVc
 8sxR2uW/Z8TcGsu+5/ZkhBVAgVi2dd8Y1VIBsvOnf5jFH3ObihQo5zbB6nagek6AgPZF
 MCy8ye0YsCMyT3CcFIYXyqm90XbsQKU5lXBbty+19gs5NwzJc8fUFA/jMH8z72TDIr2G
 3HRWjoLAhYnYh61oqzC6s2TBADbGpxKJ/PY3GgZW9rUucBxfy5g3ClgG1PmhoaQvy5qg
 QfmA==
X-Gm-Message-State: APuU4Z8NIs7Cr/iQ9iD3GIoezDADyfBjP4Md5mX+vGIPg0vYSfDcS1Bb
 RHUGPAm6ztYxBbTaPpP283/pFeAAZxZ8cpZUCr8eFiroUJl+HV2sy7S1+6XkdKdqZHI=
X-Gm-Gg: AZFdTZffmx2VqaqJDp8pLZPdTtIBc7PpY9IfWmrxhBctLdCt0ch10bZ55d8kxEP3OOc
 b28sXPZnZdEDs+IlqBQ3xKsLqI70imPz9hjDUZUpQYwyfHTfzL1ZZ+z07QLrcyosmg8VwKVb5XT
 rhS1VEaSW47lX6pQ9sloCowHzXsofgnu9JNFPh0F3ZQ6CLkIJEO1NDnRnD0iGCTbtuZSzVrMWPH
 CoowaiEbB0wuoxGOFkrar4COxnAZ5WI4py7uu/iFMe5I7fLeByEJa8rN6/f2GEbRgeuylG8Dnn8
 aNYdWCxDQAzj1huJMXjGxhJnChQIQ5Q6Rww4c7FUB1PP3ssbseB/xrZuq9oebtEP1MVz2D++hRx
 c5ssLQFGNcSVsVLHSXNqZ0+uF/hAGvz1Xg/sLnOb5r+WWm2f3c1I1uSY31mh6yHiDBOWE3DhbqR
 6wZOyuS+/wNAidH9zmvDdLesd2QbCyI5irMguyc6b2XLdZzy5qM9KinTb6uIGhaajlx4gB5/X/B
 z24JwUUZJ4v+kJwL4IBPeNpQn/UOYVFIOcrqfg1iu5HJbiTnb7jgS3A7bZX/6bP3Pt0EPuT0VKV
 QPxoypPVxMSMg5CQyi0LnU1KwApm+6TQ2o/2WZkppA4iEmbDtvHCva25powh0RfSMDag4HS1mei
 8+A3qQGSiQ+wFIcN0OEZZKWitBNMxzszU3d99AEcc2GtfqHRSRMWyc3l7MGTVbBL5rtWwZw6685
 HqCWXVl1UdB4KphnD7Ja5VyWJDvVuwp+mCXK5tx129QBOSdMzU1D74BYLKGVM9a8+zJWTagB9lW
 U67
X-Received: by 2002:a05:6870:d6a9:b0:49d:e65c:34e4 with SMTP id
 586e51a60fabf-4bc83571df5mr33315887fac.24.1796090564135; 
 Mon, 30 Nov 2026 18:02:44 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:18 -0700
Message-ID: <20261201020116.1873731-53-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-types-python-dateutil: bump to
 version 2.9.0.20261122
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .../python-types-python-dateutil.hash                         | 4 ++--
 .../python-types-python-dateutil.mk                           | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-types-python-dateutil/python-types-python-dateutil.hash b/package/python-types-python-dateutil/python-types-python-dateutil.hash
index e4efd3686f..0478edb349 100644
--- a/package/python-types-python-dateutil/python-types-python-dateutil.hash
+++ b/package/python-types-python-dateutil/python-types-python-dateutil.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/types-python-dateutil/json
-md5  113522414b63246aff0a477fb0aa0a57  types_python_dateutil-2.9.0.20261104.tar.gz
-sha256  5d0495702a5f7343741f5d842c531bcd1c941da8b4a85307d52ef43ba80252db  types_python_dateutil-2.9.0.20261104.tar.gz
+md5  761129508b114744f38b5efb70c46192  types_python_dateutil-2.9.0.20261122.tar.gz
+sha256  1db0012e9e63028891e36fd8a9f685dc4e8cf89353fbefcf6b1eb55538e9f7ed  types_python_dateutil-2.9.0.20261122.tar.gz
 # Locally computed sha256 checksums
 sha256  295f8538c94ae5c3043301cf7cff1c852dab6a786a8ddee471e061b40d5ecabe  LICENSE
diff --git a/package/python-types-python-dateutil/python-types-python-dateutil.mk b/package/python-types-python-dateutil/python-types-python-dateutil.mk
index 12dd6b462b..7da3f3f78d 100644
--- a/package/python-types-python-dateutil/python-types-python-dateutil.mk
+++ b/package/python-types-python-dateutil/python-types-python-dateutil.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPES_PYTHON_DATEUTIL_VERSION = 2.9.0.20261104
+PYTHON_TYPES_PYTHON_DATEUTIL_VERSION = 2.9.0.20261122
 PYTHON_TYPES_PYTHON_DATEUTIL_SOURCE = types_python_dateutil-$(PYTHON_TYPES_PYTHON_DATEUTIL_VERSION).tar.gz
-PYTHON_TYPES_PYTHON_DATEUTIL_SITE = https://files.pythonhosted.org/packages/8c/da/aaf5b20ea6c9e714fae9fdc611b68bde4edcba0aa4b1b853fc157d3d7b37
+PYTHON_TYPES_PYTHON_DATEUTIL_SITE = https://files.pythonhosted.org/packages/9c/e1/061ae807e1d0dc1cd54ae2b43e04bbda4faa80d5ce2b81ed1bedd34d2c27
 PYTHON_TYPES_PYTHON_DATEUTIL_SETUP_TYPE = setuptools
 PYTHON_TYPES_PYTHON_DATEUTIL_LICENSE = Apache-2.0
 PYTHON_TYPES_PYTHON_DATEUTIL_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
