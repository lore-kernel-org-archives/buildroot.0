Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154B1606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jvbWxtXT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3kU7Qpk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DAFC860836;
	Tue,  1 Dec 2026 02:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HYbsKXBSJpvW; Tue,  1 Dec 2026 02:02:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D22CD60858
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090541;
	b=SuWKDQvSC1xvf4PoVngps4FLVxlmhbm7jv05b+DqJIcBpfRWTcgymGDg40ktqrWbxH7e
	 cAhRNzQbxCK8O5dfJWDzlrwdWfKQVgckF2YBbcIv8qzJHeE+anVYjbNSlCmkhG/da5Wu7
	 bUFYgH8F0Xz0gqlyVM7Ho5Bg/oYkT/ATc/JZ8dpIsuX4EhRelyYeU/zFftR0BiYNmop6f
	 NJW8yOFkm8JASrY6/rvxTJEDVIV1dyhe3uu2EXEMz0sl8VsPmDCR/i6ZaK3CvCQ1D4ADN
	 D65sgWN3Bn7uCY5pcpEWufju4P2wAwYtinCXde5gqYaLKvVXfJiO5CG76zlMyvVJK6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090541;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=wvgdwt48IzvyJNnD8shOyIsE/nLyS2yI6rFzTEc3fOc=;
	b=HfNa7Sz6Krx+jONkjiiBNzeotcBYqK6Zn+KsWQPKVUKnXDDZwNtOa6Wpwfl9+FfmcMgz
	 iFmWUTNJUIUDbXDbRfGXK65qPJ6glBvZpr3NyT10mNs90N/HNexRfZ+NlVexRnexGIsvP
	 duEdCxLoCGLz+XcWdOpdqUUAVbShKs/ROmWzLuLidqxY9c8910k5CyR9GDVCLa5N8koQo
	 NYH6u3nWheHDenj8sIH5yhDbWtzIqUSYJRPbcq2xYail51LczBtAsm+A+AuoVn+zZJZUX
	 t14258IYBV64Ewe/LC+T+PrflsCbkFeorW1r3GJBiWXh8KzyjVCjJcX3DLXbecCFMtw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090540;
	bh=wvgdwt48IzvyJNnD8shOyIsE/nLyS2yI6rFzTEc3fOc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=jvbWxtXTqU+MgJ2G7s9l/Ct3Dyv/ykrHBScQ01hY0GlQEib2P+84s3W9qvUt3Yrhf
	 TLYix6sSuhHMrTpPiIen8HqMH4vDETN7Gy3WT2X/8RiZFuS3ZmAY42R7W/gHyERxzM
	 psZ7VH3p/hRDMGJhrXL12f5XDP92TP+yqK5ZIcIaEiMttarZUEu9qDaO7F6HnhpPgB
	 SLbSfpMl3rfRu7CnkOYAG38+bpJtt3e7dDDjxhm1x/O01y+AQNsnerdLCvtmGvVLh/
	 GXFGw2Q/8nXTMWvTZcn/p2eSeGTirfmJkRqD9KNU74YziQq6o7zzZNCr1r/3ZgiLaV
	 1Mm3GVgZDi3jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D22CD60858;
	Tue,  1 Dec 2026 02:02:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15589325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F020740353
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eFPVs6YWwSdK for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0230140079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=B3kU7Qpk
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0230140079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:13 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-486f013db83so3570925fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090533; x=1796695333; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JIuSpNAL+ED8SR/g9WB0Khfg6U5c93fwoQujudGXZM8=;
 b=B3kU7QpkTPhCQooLZHzpaeZLk6K2f/lvwr+eBs7JKojFtICvrtBJgsFmpkhGhzEUXT
 fkvJDIiMhWCYx6UCPPYJXJXAYUy42zfLmWXfJ9qd7vOzR51BFn39d57yq+fwR2zoA2PT
 e+iaXc9pUjaPOOF+dLMpjd/XQ6zsqp2z4ybo144OojAEOf2w/4FmB8B3bflj8raxDuT3
 wEI/ea7gWHdi2OUiudxWAT9RluhpveWA3HXnIZrOMEkSf2Kmqe05l+xwVK7BwowK4hnN
 hpovLiK62Paxav9Zcaz27ZnNiFSzH54yfe1Ud6hnPbaYcZAIMOiL35af3Apu6wmp+Nkn
 YaPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090533; x=1796695333;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JIuSpNAL+ED8SR/g9WB0Khfg6U5c93fwoQujudGXZM8=;
 b=nxr5BsTXe88mK0WawTGVkuTgxuJD0nV5lnjy54mRjUzImJN8Avl7mTn7NlRFtvKt7R
 8yP/3jpKxnriV5kzI4stZYyZ4zrVp6OXt5zDPtYFPhbW64RK5C6GUcwDTDjILawdqlk0
 lBmhupJ/0DtvXDfGOQWe16MzgZzxdE2FRzvySdXsKjFiyl7YIeUZBprHnRRuwNpgObUV
 VgcwmEYqtyJN1FOs64iPciQqsCCZl+sBwmzFHgF5VBbVAsJPe9RyGko7FX7bGl1QaF/8
 g0GZrNrz0qVRSKyAhnhILTYrWfHsz/+iMlEe5jS12M0CHL9IS6PJeXPzdIDo5g1CJRr5
 b7nw==
X-Gm-Message-State: APuU4Z/h46cyh/rD5lIT48sx5UOg+HnUpRorXSkRQ/dKHMyMgP9X9PT5
 +5L9jEIvVU9TKbKW1mHmuDYFGf0Wy0zZbCQhyRRSw6cfyzOz68oVXqDdl9FStdtWOvc=
X-Gm-Gg: AZFdTZdDHkey6/fiV/bjSBst0mDKUh63pN5DTTsWtyovUc5lvSrub8MPXXi+dbAv3aJ
 kvfMTF9lncNdiOdiFsfP8afd03p1tOPAWOh6rK4QyD/UJafAFpXx1PvvueBaSzzeKAcM6pEUguu
 udPY1pxI5u0Fh4Y9BosB3HBXPAW0h26DZQZ3EhFfNryCINvdpCrlhbXAiGqqxtVWi1dmRicdWEC
 gr8kmgyt+w8etMW0gGGJJrRaYlNAxlDq+M4PFmCpIkPLXJZnpfD+GO0zzXknrxh1CHDUeWpRdYV
 Q0YHVo0zi9TkdzvNTzRLFRWIpH/CcYYt0l6R/NnUXxAxLxFyyEy4c0hQMylKhj4SRrCnKJVnJ3R
 aM0BBaaUNM23469zuywKK9KZh46h8fLACM0s0UnaRke8mTJeVygDYCgzo7i82+WvU1ttGOzBFgv
 I/iWlFzt+/7INshdFEllvwrsCl0rUQDnsNsrNfBJVW8I+eRq/v/Atxq1MOqSXKxQsXUd/rIgf8f
 ieVlj5AyaKEBSoc1vkqJka+MqA8+VGNiCjqA3A2gBPC0hwpqOKGoWvloMMbiKD87KaQAqMPaYjn
 7knpyR49owsMZH8M/LvAYbYP/1Pa3YnlucpyuE8xIA8/7ukiSiWXWAPV3ImAdk8e+NllgP4QeKx
 H3zjIdUg86Zdrgqxh5bYoIkMv08e0To2HqDnkvG04GrGtCqkqnHTMOoEcKGJnU1CvbNif/HXJdw
 Vo4xzfMuhW7HEmOu3PoHHjJqvdg+RTEPRhjZV5Vs+Lp5d/4+ZDmH8LiBtc8ZCpHrFIN2g8Fopn9
 FQEhQ==
X-Received: by 2002:a05:6870:30c:b0:475:a112:1275 with SMTP id
 586e51a60fabf-4bc838692a5mr34091127fac.34.1796090532579; 
 Mon, 30 Nov 2026 18:02:12 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:59 -0700
Message-ID: <20261201020116.1873731-34-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-packaging: bump to version 26.4
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-packaging/python-packaging.hash | 4 ++--
 package/python-packaging/python-packaging.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-packaging/python-packaging.hash b/package/python-packaging/python-packaging.hash
index 9c5280617d..7b58d1f789 100644
--- a/package/python-packaging/python-packaging.hash
+++ b/package/python-packaging/python-packaging.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/packaging/json
-md5  c6809ec56986682ceffe573b8778a1ce  packaging-26.3.tar.gz
-sha256  94edc256424af38762eb31306eed28beb9f0efc50a8837492c9d6fd6004aed79  packaging-26.3.tar.gz
+md5  88df38c3af84ee690290797ea28c701d  packaging-26.4.tar.gz
+sha256  c4b671c41ddb9bf26e543c37723610d28fb6bf7affc4da17cf048d419d2c062a  packaging-26.4.tar.gz
 # Locally computed sha256 checksums
 sha256  cad1ef5bd340d73e074ba614d26f7deaca5c7940c3d8c34852e65c4909686c48  LICENSE
 sha256  0d542e0c8804e39aa7f37eb00da5a762149dc682d7829451287e11b938e94594  LICENSE.APACHE
diff --git a/package/python-packaging/python-packaging.mk b/package/python-packaging/python-packaging.mk
index 0f63da0411..40768af1a5 100644
--- a/package/python-packaging/python-packaging.mk
+++ b/package/python-packaging/python-packaging.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PACKAGING_VERSION = 26.3
+PYTHON_PACKAGING_VERSION = 26.4
 PYTHON_PACKAGING_SOURCE = packaging-$(PYTHON_PACKAGING_VERSION).tar.gz
-PYTHON_PACKAGING_SITE = https://files.pythonhosted.org/packages/7d/fa/3944b40b07da9ce895c0e6303a5ab7d53da063554f534556b134a54d6093
+PYTHON_PACKAGING_SITE = https://files.pythonhosted.org/packages/c3/75/ffb1dc0ed12352139fb4ca0e3fde4325a23e3d0f3f40efe89717bc4f557b
 PYTHON_PACKAGING_SETUP_TYPE = flit
 PYTHON_PACKAGING_LICENSE = Apache-2.0 or BSD-2-Clause
 PYTHON_PACKAGING_LICENSE_FILES = LICENSE LICENSE.APACHE LICENSE.BSD
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
