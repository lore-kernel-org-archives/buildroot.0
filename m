Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF2A606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g3jtz3RV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wtjbsztc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D497A40BE6;
	Wed, 23 Dec 2026 22:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OURMR_Zav9pk; Wed, 23 Dec 2026 22:10:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BCC0740BEF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063815;
	b=MTygerLkihMH4Ya6Dy/y1riSBXV5oYlpsnXJ3F9mydvLrrMYEGU1StZE/LKjvaIvX6tA
	 dflWMefKiBeuqwBKEzvESa3J6xqsy2xPd5HQ5q8pE4TxqoELxLWncwN7NXHGvk+AAXHS7
	 UWTCREF1GuLlnQkAsay15PGMJSN4lDIwwyOdm6Rq7wydNINdiDwvsy3iip1me7aVf1pNc
	 CaRyKxXrpTBPlJbjMA+F9EQzAHNn0BJeDrh63Bf8BSzaIHcWfLWNG38PGG99LXAKqYJ07
	 Bayk4bTG+gCIkXkKv08cL5nXBEwjVfzrmJfNBnJ28GK1h0wzNpRGZ+NXRRioWlEdJLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OLB76oZ60Dz8ShZIx0moOnOw5UUTO4GdZ5KPSP6kgLY=;
	b=BKYh3zuvXfdSlu6WqKXfsSm8s7THkt4OR2RRP0vGYdvCRvWVStonFwhRtUf16fjXsDmD
	 NdhpIcE6t3dTPF+5w2LE62yHLMhRSfmrsXn9peOqLhNAhF9/Lsh9dLqdtzFC1EIVtxiuK
	 BuXZPARDKJIHczSp4tAn0i3GJdnF8uuRMrt2cMu8Sh+3AHRkH3CHwd8Y5CzF96IQ1BWmM
	 BVxfLkTeA5R3VTgcF5nu40JEFUpAkTtAtolCJT6WtPU0eLET74HzglltOcy5E1/u3THFr
	 y/nsjffw4JSyxWrHYVhez3l5NV1TdjuGMpooCz9jX5Pj3d1GRRTOiHUgqD/blY+7L0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798063815;
	bh=OLB76oZ60Dz8ShZIx0moOnOw5UUTO4GdZ5KPSP6kgLY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=g3jtz3RVufyF3mIyKb5ZaeCODb3FogFqdbn4x32+zXkqS+wInyaagElogLpDt/hSG
	 CgBsDKHlIZfpuhpkWD8yRZLrWGU+9WbxfALaejCkumlbD4z/F1LrHgQWNYTAtXCyV5
	 ekJcBXcZjmjljrRvZalodq/IEAG/JXjwHkWs/Mt7fiaTz21StfPc7TRVyv96CLRV8X
	 7HcNqqpjV+vK6dwR7tOVdARnicC+NU9lOIzkcfuxmO3TDPb7Ms5hSQw9cTV7iI/YZf
	 rTCZeWJiBUljUggY4eNuIA3o9g0Z9dgPEbcIGvdxrFS+EqQMXemcN25afGB8Q9YNjP
	 CokpVWUAaUytA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCC0740BEF;
	Wed, 23 Dec 2026 22:10:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B15852F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7840E80FFA
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1aY-KEMHWwYI for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:10:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C0F6D8100A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wtjbsztc
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C0F6D8100A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:08 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-51ac98da823so1737585fac.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798063807; x=1798668607; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p4vLL196LkehUtNgkY5JRIdBJvqefQI268O3unn6gk8=;
 b=wtjbsztc7DMrAqFzf3xrMIV9s/zlUEtrsyXdl8Y8oBmiJxbTFHIrygVQDnmsoZt7DU
 7mlYra3g5GJcEZlsmQAj4fOuHGeb6gLRLd4wxXIPEhKhBpZ2uNmXWNIK7T/Qdyxv5z9E
 HNkecF3E81LdYhEOf3RQodKShRw0UWtTw7r5p5PwGMitX/K433HvhoB6SAKuxDeXaYma
 qg762BfbCjNWjlHGbQ1Zuf5tbe+7L6YW0ZuQm3GNJj6IgDzGl7pLeGTtqXOCfj+gkc8b
 Us+gn9QEZZ2zMY6dlqBBtSbJmPpF5dk7Ds/5622jDPs/tkHIEDZ8adWmnAso2yu5qjIk
 DjJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798063807; x=1798668607;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p4vLL196LkehUtNgkY5JRIdBJvqefQI268O3unn6gk8=;
 b=h2pIEcSPL3rNP7qJlo9Hvl3cjh6fwIOVWZ9ZBuJGZdfZCJDE6+ueBJP6jSOQXNhBl5
 TDI93bPo1iTRNkh4SG3jeBgKkwU0C3H9Xxf5MjnOAcm5V/hD0OC+ENa6nKNAu0Z4w2Dz
 pjDEm3kThAuOAU5oFnIKtNGQJqIAEW2S+K8H46Dh/FSX3g26qUnaAZSVDCgUEW8PQM9P
 M595ZRr5lM8j9pUZU/OnZJGbmYhx6O3SihygWV/A77YVZz4Eec41JD824e9nruUzEWvf
 kp2+E7YypyedIDZqIwsdrZKyTkOwSi0+RuxbXfPQRFhdNGmjeuqrniLhXMbJ8j/D/1Y5
 WG8Q==
X-Gm-Message-State: AB4q+uEAdV8F16l9f3O64FDuMxFntHEKG4s5ROkNJnEerKnonD4I01k3
 6z0g3C2FhFVXVKx6oxJOBqInEMWjSEVNZLhHTA/WXp3/MDv2aokHq+mBp2phRDsZ
X-Gm-Gg: AZFdTZduVCwKdbTDow/sjthx5RyKmo093b8kIiRu95jC5uTx30f6FfgX4m7WXWnNVUB
 jIHreyKIaKkS7Y2Ajb0Ic5EDCUtCET+0FmFxiIxHClJpS1/Gk0XdZcafxA2s5iasiNt1XwXS6gS
 m+wLvmlPTtH+mwqxpxuoIBnWAsM5beCZqOs1DEvH8d8MQxlss9fdznu2T1VCaS12EaaQVhAnmhw
 AD/nA4TxcAe4NNKCcCzk2S/K3SGNNXLV5/MZ140/eQu6jRC3WoGe0JpswOLtg3juytfuha4EeFL
 wYC4MBG+IQew3nHGdC4oX6aaWLdBp6AHtcMgHLJSyaGJ32UYynrkjYYKI+LdPBgpzjhSwWte4Lg
 Az8wtm2PSCjJMJhv175TV7vasNM11aOeEK8o/cGCP2m+57Zo4SkUbbV6rqkk8KTTq/vF6zWe7HH
 xCc9wWfU41NsS3FQKl1bUnULx2Csq7ghlPDH28KthbIPHgTyn7xWVateQ7BFyy+bxXZWM3TlDYj
 oqMgcBcPiA4jBKFH5Iw/srq+nKB2jV2SYVWEoBvxKbiyd56UclBEVZoctglMpEamVZP1oE55DnR
 mT82bGaIfwNS0osmLVErxjKnuO5yXSsnhGxlcKF3TV1qMhyBSa6hrRJt6WXrPgVdZAvcxUlm3ok
 xuSUPu0dEMR0MznK96tK4IRouh3JgVvWtG51Cc5JuYXytBt8spcxNOHFETlTHVymlXcK2MOQ3q8
 VIN2RgrQ/AKDcRd4XF2Y0Ih5TbAhByV3agIPzOkCv5fBDEfWqlHdHC+hum2hkM2tzPqy7+cWHQt
 UeP/lknzDrjMiBuur8kjAIG
X-Received: by 2002:a05:6870:2181:b0:4a6:d645:94a9 with SMTP id
 586e51a60fabf-51a715f4c9cmr4399656fac.4.1798063807325; 
 Wed, 23 Dec 2026 14:10:07 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5227b135d87sm1611579fac.10.2026.12.23.14.10.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 14:10:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:09:59 -0700
Message-ID: <20261223220959.552929-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223220959.552929-1-james.hilliard1@gmail.com>
References: <20261223220959.552929-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 5/5] package/python-scipy: bump to version
 1.18.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Xukai Wang <kingxukai@zohomail.com>, Julien Olivain <ju.o@free.fr>,
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>,
 Guillaume William Brs <guillaume.bressaix@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Woodrow Douglass <wdouglass@carnegierobotics.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch to the meson setup type, retaining the target NumPy include
path in the shared cross-file generation.

Skip the build dependency check as Buildroot ships newer versions of
Cython, meson-python and pybind11 than SciPy's pyproject.toml allows.
Upstream documents these upper bounds, including pybind11 < 3.1.0,
as precautionary. SciPy builds for AArch64 with pybind11 3.1.0.

Update the ARPACK license files after the replacement with Arnaud:
https://github.com/scipy/scipy/commit/8670c1479d77b9634dd790f044a9025259441812

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Document the pybind11 upper bound and verify the build with
    pybind11 3.1.0 (Giulio Benetti).
---
 package/python-scipy/python-scipy.hash |  7 ++++---
 package/python-scipy/python-scipy.mk   | 16 +++++++---------
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/package/python-scipy/python-scipy.hash b/package/python-scipy/python-scipy.hash
index 27a72904d2..07c40f2d72 100644
--- a/package/python-scipy/python-scipy.hash
+++ b/package/python-scipy/python-scipy.hash
@@ -1,10 +1,11 @@
 # md5, sha256 from https://pypi.org/pypi/scipy/json
-md5  d36aba61d4b01c50551efd38ca03752f  scipy-1.17.1.tar.gz
-sha256  95d8e012d8cb8816c226aef832200b1d45109ed4464303e997c5b13122b297c0  scipy-1.17.1.tar.gz
+md5  e71b80d5afd37a5abf6e413f287315d3  scipy-1.18.1.tar.gz
+sha256  52c4b7422442aba924d03ad4019852b08a92e64ea187b933135687bfe2747307  scipy-1.18.1.tar.gz
 # Locally computed sha256 checksums
 sha256  221e59f5e910fd7f94e44f0dac77436a11338c285c6346232e4a850a50da0e94  LICENSE.txt
 sha256  606209a000716c5f66e33e180ce08434b96ed17db4975ab9723c6b5fbcc89609  scipy/ndimage/LICENSE.txt
 sha256  3df9207af2fdb861af0ae3b22026f163b9bcfab4e525dc4943afe2ffa3f77624  scipy/optimize/tnc/LICENSE
 sha256  f0cedf52503b2d42b83411a0a16e6fefac346dfad8fddc66f50050150123470c  scipy/sparse/linalg/_dsolve/SuperLU/License.txt
-sha256  0926566f9f406178d1214f8cc796e166b1213dd7c05e0c5b461a8b8ac9e50bbe  scipy/sparse/linalg/_eigen/arpack/ARPACK/COPYING
+sha256  f49da99252dee2c12dbd5c71762b0724063f4531de193fbcece550ad9a3b6354  scipy/sparse/linalg/_eigen/arpack/arnaud/LICENSE
+sha256  53c82c54b92d94ef8c2ffee82e12135c6c3fdf23c3949d7bf6315282b14d6b8b  scipy/sparse/linalg/_eigen/arpack/arnaud/ARPACK_LICENSE.txt
 sha256  106d55c931fd6a84822e5345d900273d059f1c27310d02567ccb313c5d18c55d  scipy/spatial/COPYING_QHULL.txt
diff --git a/package/python-scipy/python-scipy.mk b/package/python-scipy/python-scipy.mk
index 8c536df130..1b7496a2d1 100644
--- a/package/python-scipy/python-scipy.mk
+++ b/package/python-scipy/python-scipy.mk
@@ -4,9 +4,10 @@
 #
 ################################################################################
 
-PYTHON_SCIPY_VERSION = 1.17.1
+PYTHON_SCIPY_VERSION = 1.18.1
 PYTHON_SCIPY_SOURCE = scipy-$(PYTHON_SCIPY_VERSION).tar.gz
-PYTHON_SCIPY_SITE = https://files.pythonhosted.org/packages/7a/97/5a3609c4f8d58b039179648e62dd220f89864f56f7357f5d4f45c29eb2cc
+PYTHON_SCIPY_SITE = https://files.pythonhosted.org/packages/7e/74/66de6258867beb2ef08f35f9f2ac017a52cacd5081714d239ff1a442d458
+PYTHON_SCIPY_SETUP_TYPE = meson
 PYTHON_SCIPY_LICENSE = \
 	BSD-3-Clause, \
 	BSD-2-Clause, \
@@ -19,7 +20,8 @@ PYTHON_SCIPY_LICENSE_FILES = \
 	scipy/ndimage/LICENSE.txt \
 	scipy/optimize/tnc/LICENSE \
 	scipy/sparse/linalg/_dsolve/SuperLU/License.txt \
-	scipy/sparse/linalg/_eigen/arpack/ARPACK/COPYING \
+	scipy/sparse/linalg/_eigen/arpack/arnaud/LICENSE \
+	scipy/sparse/linalg/_eigen/arpack/arnaud/ARPACK_LICENSE.txt \
 	scipy/spatial/COPYING_QHULL.txt
 PYTHON_SCIPY_CPE_ID_VENDOR = scipy
 PYTHON_SCIPY_CPE_ID_PRODUCT = scipy
@@ -30,18 +32,14 @@ PYTHON_SCIPY_DEPENDENCIES += \
 	zlib \
 	lapack \
 	openblas \
-	python3 \
 	python-numpy \
 	python-pybind
 PYTHON_SCIPY_INSTALL_STAGING = YES
-
-PYTHON_SCIPY_CONF_ENV += \
-	_PYTHON_SYSCONFIGDATA_NAME=$(PKG_PYTHON_SYSCONFIGDATA_NAME) \
-	PYTHONPATH=$(PYTHON3_PATH)
+PYTHON_SCIPY_BUILD_OPTS = --skip-dependency-check
 
 PYTHON_SCIPY_CONF_OPTS = -Dblas=openblas -Dlapack=lapack
 
 PYTHON_SCIPY_MESON_EXTRA_PROPERTIES = \
 	numpy-include-dir='$(STAGING_DIR)/usr/lib/python$(PYTHON3_VERSION_MAJOR)/site-packages/numpy/_core/include'
 
-$(eval $(meson-package))
+$(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
