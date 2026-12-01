Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858EC606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bFTPlyCq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtF+nL+4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 617C160E03;
	Tue,  1 Dec 2026 02:02:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5re52LI4X2Xx; Tue,  1 Dec 2026 02:02:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 55C9C60860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090572;
	b=q/bAUhL/H9JJHeEbXB5MOlRw+9hT7LrX6MmBC3r65JluOaq4va/JJRpHySQw9vXmEUSj
	 PCCXCG/VblQXr0j6rLIbk3FD8j4P4O0fjvB1K/fNGfjFIGyO8hJZzGBkRXk3BFOZZE87V
	 OEbO3DKJVN5RApcAa8TXu/LWlJ4xJTbJGon/acXZmyBuKh7JlkZ75UmsF9WcTWWORsjpq
	 gp/qwQrlmhK5hgym6NG+/W/RdCvfYG0aPea4Fy5L8m03D6LGiZGKs1LvE1ef6BgdqTcfS
	 FZqPoDASbLwY13yjHjLkJl/N2W+yvD3dYNi+G3OPaqpyWHK8KskOlGHma+dTsmEsXxg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vnoPHLGxFOR1uo2Ne8QrbRnYGSIP5LFnpyMmHMhLUB8=;
	b=joPFigCK4JNV5Yc/br4zC/JSPvf2HFq1uY6pcos8XfQfBNBMbQN3CmIuKjPAxPqcyBrd
	 N+u/yboYL2vLpUK7bVrg1vBQJXhYIvcppxrGux4Q5GEE5pJbTnQr+9qSe9bmr6+Mj4Zgo
	 iiSr6518xL/fb099ZKfRJjFzn6HeIKB1Z19IQQweOhmkIXdPqHco+Bs/k4OCv2m8Ta69K
	 Cs/YB+zPUEpFfHpdPAO9n8uewwOOOpHxcfVTZcixAV6n3lcMlTcZ2vYZ8Wb/PNfazn0xu
	 Nf9LmFLmrtET1ZEy6UkVko4ivcD24LwFzRGp6WxOglVI8Dracd6pc/A9jZeEF5P9L/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090572;
	bh=vnoPHLGxFOR1uo2Ne8QrbRnYGSIP5LFnpyMmHMhLUB8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=bFTPlyCqIrjirtUytP1i4YkKq3uOyz4kTwl2Jw0YAgP4R9kPbOxtbLteBrC5FhkyC
	 7VYRV2vIlAGZhsRrhMZm+UqqyoGvWscDnAsbC0dVH4tj4o6Pez4ntVeT9CK+cp3e5z
	 A7thJwzoNDHwRSxHQ6b3t37h/bjsOIwLb4NKlAT7Zi9qWZt4XmRg8/tHmBsQ1Q5Pwb
	 gHBUhifrpQZnqzoWrfKcoQYJ8yTd0ZEGbW5bjCJX9BibHS6pWqZ4mCZjNLPgDowaiS
	 KMycPGTOKvj6Y0ojfcLZ0r9t5gHD9z3BQ4mymH7V6pHOxI//nVJq/oLgjkw/++iW1B
	 /+L+suw6jIZZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55C9C60860;
	Tue,  1 Dec 2026 02:02:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DCF68319F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BB0C04074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z1QMxK-htjDf for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5B964074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QtF+nL+4
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E5B964074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:43 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-48eee44b908so6170926fac.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090563; x=1796695363; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4LMVvf3PQiB+qnAy4U8U0MrhtB90gM0UekgxbR20S4s=;
 b=QtF+nL+4QvDw2Z51u9I7DuaDbjC+Jo3G4HShwQ743jvd2+tecT9DBB3DWHLAHyIA3C
 yTqCj/nqB+PUOI+kf0e2GGFynFeTn2N70KDuVheaywvUnpdP1xs5UOZLLvwrCciQJV1X
 IUmd4T/pvf0lrVORHBlOeXpZT80Aek+/fsV+kLGs5SZIjEKq4uh2EZVgbDo+sPMh4R6G
 wdU64+f9uoqIY/DjpnqE5E/KM+cdLImoJFOCZfhSM9W/gG4JgVXhwVdDrIti0ZtPhdi+
 DE+XLKsXH+rPCS5L7J2W7TbE/29oGE18UCTjXwGg178t1nw2tnEDVZeJdB+eq82WDwhM
 fgaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090563; x=1796695363;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4LMVvf3PQiB+qnAy4U8U0MrhtB90gM0UekgxbR20S4s=;
 b=rtq/4okdZTtyYqZZS/uI3SuxeC9WNGskxjG7wQTXgzqc1SshiJufXwEMHHYx3uDrZq
 M6oCCZafrmxQMZfnybqOJACzbw7d9zs5Tewgi/bRxM1LueCsM11ie3JBayZQBDRSpLfM
 c+TRx2y+eUebBtKTgbWHjrSbS7h+ceKd8+uAwkat0hOLe1HtTdfRNvkLTnLlMbKEwJae
 HODnyehHhHTybm3J1cKj2DpDs4e9OTi0ohkEOIuSd+0qJU3IzG/oZGh+YWVw0WeGx4SX
 LZfpcTm3Bm765r2bZHDaoJ8FDdWLabyc7dO1xS4lsVVb6zk7KbbpLECqBGvyfbmQ2p7S
 7+xA==
X-Gm-Message-State: APuU4Z97YQ6cwRegxgHJ+9QIKOiDv4DImpVBbuB8ICIxVmtIUuhietYS
 lldV2Xnx5ZNy1I0qPwcY+G4/4MMUeEsf69Xfh++0D5CQCj9ohA1SUreRagsV6r3pJ5s=
X-Gm-Gg: AZFdTZcf+fYA48E4c18AKxXOc+UTXf5UvK3JVPXtewaZq3QIBS+NIUHeY4K+NxW9D8n
 hMWgz1SyuI972LCXQ922Kdj0OUbQFYxXFpllrTUf5EAcszkv7/Eh80C2Da1AcfbRTrBoHbs1hbl
 0gsyfXUvjyrRcqZQsgsy2kmvaIA+xxnRqgqFvnvKeDO6oXc3dHX6UNtna5F5eAEAXpT7YCx387l
 09YeCWm0akhGmlL2JQKn4NcuKEpcR+Zl3TI70VO/vwP9Q6fpOgHhq+otqSQPiTWfPGLo3ZGN8Eq
 i5Ji5TiyGRKvo1u0YcqPSn4RQqae+SCSkF7oyr/iOv0bl1ffgEPdsU20zGCv2XTIMthVcezlyNy
 m/zDyqRC2HDm3ARS9l+RRQAzA9TVW48kverdmK4ExC+i068Hwx49ERk54mh9PYiRFGyeG5GSQF+
 DkScuqAG0vREJBkexhpBgYDmYtuqz2M+9heOZ1AVjb4LsMhP1HecrmuaRWN6ksH4yOB1Mplyhmy
 c/Df6Sduc73F05cXCqpE0KLNW4KxnFLJEMYQDppc1B7+54qflAadf/dhE2PlkdA7KdqIy2EhR6A
 7knjyKaBXNJfzGpFD/RRtef7DukAzdM9TEufoglrrkv66t8BjhIqqt3DUEt4eIjmk2oNJg/bxJN
 l+6JHlmzqAZMUNa6ybhK8P2qV9vkLdTjx7houIoD9AHPEqZi7ZpOLU6Nli4Q/2ptdoCRr33ln3p
 gyk83MfVAXjpwz+fVPX6vIfcIn9q/uEFNmKf9A7/wto9MjUrPR0O/nBo6G4j70Wk2LMumVcKlun
 /Xk
X-Received: by 2002:a05:6870:dc48:b0:491:47e1:6280 with SMTP id
 586e51a60fabf-4bc82991a39mr31719833fac.15.1796090562474; 
 Mon, 30 Nov 2026 18:02:42 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:17 -0700
Message-ID: <20261201020116.1873731-52-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-types-psutil: bump to version
 7.2.2.20261122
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-types-psutil/python-types-psutil.hash | 4 ++--
 package/python-types-psutil/python-types-psutil.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-types-psutil/python-types-psutil.hash b/package/python-types-psutil/python-types-psutil.hash
index 514f2c1eb1..658aab6ace 100644
--- a/package/python-types-psutil/python-types-psutil.hash
+++ b/package/python-types-psutil/python-types-psutil.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/types-psutil/json
-md5  ab8af16b81139afcaeaf1ac4d32a650c  types_psutil-7.2.2.20260906.tar.gz
-sha256  93abf22cf9a62b915f724e433bde702995ac274865425fd4a76d1d9b5828da1a  types_psutil-7.2.2.20260906.tar.gz
+md5  2693ddf67e434cb8ee93aaf7105eedb2  types_psutil-7.2.2.20261122.tar.gz
+sha256  30879c88d871c99f4a632cb17826ce8ec55de2c4884ed84e4f8f293b91c6439e  types_psutil-7.2.2.20261122.tar.gz
 # Locally computed sha256 checksums
 sha256  295f8538c94ae5c3043301cf7cff1c852dab6a786a8ddee471e061b40d5ecabe  LICENSE
diff --git a/package/python-types-psutil/python-types-psutil.mk b/package/python-types-psutil/python-types-psutil.mk
index 0e0875345a..b1d6513329 100644
--- a/package/python-types-psutil/python-types-psutil.mk
+++ b/package/python-types-psutil/python-types-psutil.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPES_PSUTIL_VERSION = 7.2.2.20260906
+PYTHON_TYPES_PSUTIL_VERSION = 7.2.2.20261122
 PYTHON_TYPES_PSUTIL_SOURCE = types_psutil-$(PYTHON_TYPES_PSUTIL_VERSION).tar.gz
-PYTHON_TYPES_PSUTIL_SITE = https://files.pythonhosted.org/packages/97/0a/f48b9b0ab5ba8599fd117309e345152bf82c756c72be2ff0f635780c2792
+PYTHON_TYPES_PSUTIL_SITE = https://files.pythonhosted.org/packages/af/c3/f2b13b3a78628887c407bee49eed3e8bfb5e23e2e8407c31146269226215
 PYTHON_TYPES_PSUTIL_SETUP_TYPE = setuptools
 PYTHON_TYPES_PSUTIL_LICENSE = Apache-2.0
 PYTHON_TYPES_PSUTIL_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
