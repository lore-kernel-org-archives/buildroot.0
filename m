Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AD7606A327
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z1cZ+mSw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VnXBPaV3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F2A1D4077B;
	Tue,  1 Dec 2026 00:20:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5aTNAuUTjNcX; Tue,  1 Dec 2026 00:20:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 11F5D4073A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084442;
	b=Deo3h/FfhK0ifdUXBlusvRAq/Dk5Ja9eFzxxldpdNIeuXqvZ1bba0vZohIksFVbf/8Pb
	 iwXJnp7vXrVKfDOUqs6bfrDaKstaU4+qjCnZN6x4kTJ4G+d3H5ZwWGKvh6jscdUr6f2c5
	 IgZQlOelV9TH2BGuyVJwsQgEc2Mku9ObuPADqXa8IxRGqdZqj7zr4waHzHJdiwsceudM8
	 x7Q6iMFCx68J4FZS8556cgjimodY7iXYGfdUKNdmEoJLw0jC1CsUQkC1FcZL1koSzvnas
	 Eq/aHufmVGEJr+R/XpKiOoAQTtnxJZZJ6c7fGM+iSghdJkLKxZN7bzIHw+/k4wzovjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Lr1GwB8faM+esLh972zLzGPAEvvF3aTP9t5Gy+gBj08=;
	b=X5/WSPiidGwg4da62bCDlheT0BCIEU9p4MIqCqB++RLVF9pjD0Eq7ChvuCYocMEQM40J
	 soIl+1AsZW/iXtOC9yXcZixKQChXFpc4KfjZ086tCKnACnmqWwZuMzg6677LB6+Osx2Ak
	 Uyl+XrcTMyp20BBaaTe8uFL3WWtlswCFptcqwXI0cN/kfvnwe1nF9/7SPWCs007DSAW29
	 B1BefFUjkX7SqN6mUqUYevijQaokMTVSiAa9ImXT7Q/O2WwReo+KQo0FSkdq4wvB7m8b/
	 uRHEasbDGcul3IDx+i2HlzrbHHb0IBFqzSfZeQIum6tNlLl+/fCa5p+Um1oId2DhgBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084442;
	bh=Lr1GwB8faM+esLh972zLzGPAEvvF3aTP9t5Gy+gBj08=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Z1cZ+mSwtoN2m13p4loF+762RIoMj4MAOpABRRonmBFRyGv0XiW4r8Da46PORuqWw
	 KXKdApRayAjfn2g4RN7+Z/wZAiACTXbhSg2Jk0wbzD7G2x4ZT4DspoUcFsthjuHlno
	 Nf0ho9GMvZj1bBhlPOn2u0ufWH2sgzfJ3tfWlZqgxt3Uka7BS/Cukdz31YnZpDlrdb
	 HZ4jWBLBxVD+RSPELWs86BhErhRfNibR2Bif3W6YgeKsHq6lRvOV/ei+IOvLLPRLWw
	 a/7Kd0eMnA1KJ182vSWQ9xOMijwuaEAvGslzmiJBdg0kcPv4ErX7TI8WfH53Bb1HCd
	 nHja97gq2gH9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11F5D4073A;
	Tue,  1 Dec 2026 00:20:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 19475325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0B2EC4009D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cBkQh9JbWUKq for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 29E8940079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VnXBPaV3
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 29E8940079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:38 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-717080a2d50so10313651eaf.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084438; x=1796689238; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=1pbFuQWiLH/BAIu3sB/wSDVmQMPAyGYhHlvGlGMymcw=;
 b=VnXBPaV38Ig4rQp4j7hr1rdeowu0qRQr4S94Pi0/sVWKL0l0UTaTFDRf+SC5kVB0EK
 U06FxIBt47eozlbvZ8nCHAdSjvqwZRELP2er5OICgLpNJX0jDIUbVNNT4/9olUrNhutD
 Es7SagvFaTUFnFAZRooIO7+e9cKjsHnTZFpqHIIZ6cnfUmptiES0jvyqpetVLnBIqqrG
 3zJWWPgYZM5j3ZY4tXnf0aln3f6PWrcqOVI65VFd10b4BZCklYxVDtOt6vSpNpvytLzw
 rBVZHD11Wde4rbbMmmNgLq6qHS59hnHnWG2efisNSehObyThGdpNGONzwcy8XSq7PtbJ
 7eAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084438; x=1796689238;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1pbFuQWiLH/BAIu3sB/wSDVmQMPAyGYhHlvGlGMymcw=;
 b=k22HA2dfTCadZA90QWQ2lnO5ulGecDVhHSv+Z9wGM6lHRCJr1PNTeToyGZGXMWXgpT
 LnJ4KtuXH4p0RTUuuamaf0CFu7PMKymqW0j1G0NK4CnUUTXpk3ND0U0gNpo1VtbzkMrN
 bb2vUCTG2RB2zjLJHkGIaYXboyuoCKbkOOR8YXmBAxVelO2bn2tXUDUr/ZzUYWxGY8tN
 J+9zrLOKCqVwjEnV7cjdO8N/HA6aB/Z/bvnpyXACr2UuSMkkeg2HI3hvfM7S0eSkW/UF
 mZxd1Nm6SB7ClIk1v0ES0v18QlCRGeiYi2M5Jsyp4Dgfid0Ng6w69f6P6eakMrs+smQR
 PheQ==
X-Gm-Message-State: APuU4Z+sMzFAOuhGFFBHVm8avBnqrLMgTDpuSkuTOKgozI/UQqwzmjns
 jy4nsxFiojv4pRhJg4eLsummCBfNBZv1w+JzSjwSW5R3egVDaa+teWZssRB43hkO
X-Gm-Gg: AZFdTZeYuuMuH+ltfM/hXparW3hhFEtqxGYTAX1UNyDrfMpW473Veyo74LfQAivBszh
 XmDWhhkgob14hvV7zKJQ4PIqdHUmQjI37eJ0Kq/ii3PIHHPgiMWy0aLtKzW3fHJGjBF0u3/wvFe
 eUzKLCREHyUupcJajNJk8moWc9S4Tcj3tPJCrc6AKEYvwWaJj9w5/ZnWVO4/f2O7VG351zz6Bcl
 hyS+acIGJV1FFXNbsu7tMpoBOD3Jptj8e+UZuyvsUiI09BmGyzpxzHDo6/HDv5M5mUP++oReUD+
 o+RZnqJ4S39TS/+j7gpivgLPj57rna2nPiq2kyzx/yyhqAlvHuCmQruwiFW9xJJIHmBFPlSv8a3
 oTqKbFzmJBBDtlt5L0zy8+yN+mKUDkTe2mngjwfXNe2XKZUgTPGHDvJQNMTOaL1abUUrgCXmT4c
 q7jAX9T2CzPm01Awp1oLYvIgxfKKa8MJgXJrPCeIFQHZGHI+FXmD1Cp+gjwi0LcTfv1QpjOpVU6
 GYW93BLn50frHl69kcFtwXHFois/QtQS1ddXmfO8R5fVoa5SAxnndfN4CHDCSgNNQhzXLgPTpKe
 nIGFOhQwmfEnAY9svVbPy4oMueyVTcoDwtJ/n0JTz+EdTbUjoLLEt2Mvvw4ytAlRONtxzMSBAK4
 8oW9QncCwE40uu33/hk5/cUdidtC7wAE5AI4BR3Y01LSOgtHXk3HjpLao4dA9+n8oW1544lUUwT
 t5++ENOvR7wcDSzjj14ed9HHtmvo2x7TNn2zpZI6HodDTmO6mB4+1FIvwNG6e/vL80KYSUL5jbf
 0uF
X-Received: by 2002:a05:6820:894b:20b0:71b:c1f8:3350 with SMTP id
 006d021491bc7-71bc1f834edmr1680930eaf.85.1796084438058; 
 Mon, 30 Nov 2026 16:20:38 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:03 -0700
Message-ID: <20261201002025.1461003-7-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pymysql: security bump to
 version 1.2.4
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
 Steve Calfee <stevecalfee@gmail.com>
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

Fix SQL injection when escaping sequence parameters with the
NO_BACKSLASH_ESCAPES SQL mode enabled.

https://github.com/PyMySQL/PyMySQL/blob/v1.2.4/CHANGELOG.md

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-pymysql/python-pymysql.hash | 4 ++--
 package/python-pymysql/python-pymysql.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-pymysql/python-pymysql.hash b/package/python-pymysql/python-pymysql.hash
index e08aa83435..9d36f0f304 100644
--- a/package/python-pymysql/python-pymysql.hash
+++ b/package/python-pymysql/python-pymysql.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/pymysql/json
-md5  fc45000cf0191d5c6a22fe01e7a60302  pymysql-1.2.3.tar.gz
-sha256  d5b288529782e536ae171866df3ca9dc4f6cbfb3cc2f18e6f837fbb90dbc262b  pymysql-1.2.3.tar.gz
+md5  52cda7f89cf4f1c3ac6c6ad77ca15e14  pymysql-1.2.4.tar.gz
+sha256  491558165b8e11f3644c5f9cfb30cc9c9111ffd54e53d3aa91b9a0a20be2294f  pymysql-1.2.4.tar.gz
 # Locally computed sha256 checksums
 sha256  314120dc65f0800f738a4b31400c76ee14decd1fbe77ce9c3540a421b86ea7b6  LICENSE
diff --git a/package/python-pymysql/python-pymysql.mk b/package/python-pymysql/python-pymysql.mk
index 7459286517..299464ae50 100644
--- a/package/python-pymysql/python-pymysql.mk
+++ b/package/python-pymysql/python-pymysql.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_PYMYSQL_VERSION = 1.2.3
+PYTHON_PYMYSQL_VERSION = 1.2.4
 PYTHON_PYMYSQL_SOURCE = pymysql-$(PYTHON_PYMYSQL_VERSION).tar.gz
-PYTHON_PYMYSQL_SITE = https://files.pythonhosted.org/packages/b1/d4/c15b459e25a23767d2f4065ef40968920320f04e302889574310c21c96a3
+PYTHON_PYMYSQL_SITE = https://files.pythonhosted.org/packages/c8/69/808dc3d9bcc7d2841cdc2909b978c64eb1c450b7cd7b42d5907f7de7567d
 PYTHON_PYMYSQL_LICENSE = MIT
 PYTHON_PYMYSQL_LICENSE_FILES = LICENSE
 PYTHON_PYMYSQL_SETUP_TYPE = setuptools
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
