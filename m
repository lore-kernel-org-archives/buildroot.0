Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02427606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gDqPypC0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBl2IBPk
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CE44F40C6E;
	Thu, 10 Dec 2026 22:38:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8hdZwBcqsq43; Thu, 10 Dec 2026 22:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EAAD840BDF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942334;
	b=HnVJp2+seUM7pew7tnYF7mPTkggBPsIjA28C6iMNaXBIzvP3yC7h5Yj9Em9vWpkmeFvm
	 +faPuaNaqdIEeC3fcNPHjOlfJOXD9uk0Bi09T2vn2/dXWJce2LVsiB0nWonXWLBwur1XL
	 oyHQXwZDVv0xe0nob1SjEkfdb65Y+LjXFYac1F9zsddIBk89Ae2pLM+3ReMkcPBLvTNGp
	 gbsZH0VcI6N+tNILCu/soTXeJHoNeIun1stAsjr/gBnIZGJZJd3Z7Teflf8sOiic7Bbol
	 OQ/c+LLUhrQhgVizMxHJy3PHgtqNwlqWEvYLjememTaHVTCBPvOcxN90d4UKlQD/c1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ia3QSt6BLg33mTnQ9KUg15hq/T+Rxm+DnCJlxAX5xsk=;
	b=HtQ7/VHPpezmiLF9ms6kZEtbKmJJ+O2imybh/eGTU/Kvh0WEz+jEWIzWXj94kjbP9lsB
	 8DhxFl2OoyzjnhTXv0VLNH7D7K+81OyEZRxoKdwmwduadHCIie4vKz9pryfDKBDufqm41
	 FhZcfjKXiZxhbPVbKFOHOKnmhLrv9Rc/ommknDiIGe7SJLQ242DxpKo6CDZwVLCbg3Qks
	 gYfJyL/xMM0Xigiw+2v5b36pSN1HVqSzSOU8jyxETvqCnpzR1z3Q8E4Bkt+SeVZwM5aRz
	 mT43WTWmR+F9ulrniqGH8S5+cjINKG06SKJB1xQupHLD0Jnp/sGZuCVKNiHnU59e86A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBl2IBPk;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942334;
	bh=Ia3QSt6BLg33mTnQ9KUg15hq/T+Rxm+DnCJlxAX5xsk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=gDqPypC0JlfhqBXEODZp2A/Ui/YaGhXhqrrxQjfG7dQt3sC8WvVyfqy4opDEAEOA2
	 8z6/4LlB+Hkoq+9IFPeyow0YD9eiThmd78TL5WB2VJ1cHwaFGa9MuKQUKuAtPceD40
	 rAJvfXqdAJIoquVjS1zN4g5szjJjsPqquSqZg488y1k5gp7qT/b6hZmqLcUPMn4TuR
	 cKtYzhYyqIFOzaHCzzxgSAi+nAc0bOzwlmYePjIdtvbzngRHHWzc5Qk/PcVg6l6oDh
	 RLJjI89rm05Vly3A1ofzrep2Pt34lw+gqxbUTBfzjgO67rxW6si3ndC6t8A1ZT5hNV
	 84vKxJqcIFQgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EAAD840BDF;
	Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 278CC364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1986A40BC4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 62ov-8h01IkC for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27AE540BDB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LBl2IBPk
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 27AE540BDB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:48 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-716c0217635so172518eaf.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942328; x=1797547128; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZZ148kC9tyxuQGvtWWz3IbpYJXVJuNpmcWunld09Dg8=;
 b=LBl2IBPk6/Ni5JfV8++cPnWU/9Sf7Nh1BPSK9nyZBdLumPWUtAK7hbJ0UqeSk99uOt
 /mulVXRqj2nSAKl9i2otSwrUMTLupB8/4JQ7ADkKt2FPOyq7bnQFG+YqqnoFkQ+lGvkO
 cSWBjcHAls02UiWKU5ftJs/015fTCktv2sTY9bz09uEVTN6mW/TFan1XVa4HodiOQUI8
 3nAZXp7RWg71XUJ4c3slNxOmYxzgVuoxJULtRjA6bGyqAbaT4CuRDqbLAa65okhJJmCk
 9o197NmKMfI4PBSnGTs98pTnyv9+VTsIWHqGNmVcwTsawmyauWlagJbrSF5Bf7C+jZtJ
 nOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942328; x=1797547128;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZZ148kC9tyxuQGvtWWz3IbpYJXVJuNpmcWunld09Dg8=;
 b=ZteeXNALqazMNqVfhzktEmMa8KkhUaSBCiUYHRjLUGg/ef+JwyUmQz5tVudASzeEuv
 ZiA3ox+NrL/X+7KrToMDJcZdMVfUEpuMUlAO/z8uhmX6x2eKrvkeHN+5CzbwI8wZZaKM
 jt7eSlXYD/Y1xj4Brd/SYmC6hZpzvuJPG05jOtN58gTsAHw8ZiHi9jOPKBRhKjSTIaZ9
 MsC1bdHaNneSGRIdZ1oot4wVCBfiUx2pwY5gvmorQLr4mKGyaIUPOsjMGlZ1jkUI8GM8
 6Q0obbiydemaFIeM/3Z5zK7JGCsjOTk35LPsGTQJPUWKQft0NDbfxLEvrkq6robccDub
 Zeqw==
X-Gm-Message-State: APuU4Z9IALQSuVuaOs4nGfQF2jTGrsIYALWP4GWgNGAupO22VKpbzqfm
 TGgnR/2LhZfzotXg8Mh8YdS9NWHQTuYMrsW4nFl1IlcwZIQScso+i26KkflOy+8X21I=
X-Gm-Gg: AZFdTZfdSGbB03NOL2y04rr4UPyvyEIqE6q+BaJ0mWUh2ZUq+aHt/6PJZb3+OS/uZRa
 b3vCQ8/lyZmWVZUBdRZbOd8BcSsvp9ux3SFhB+8M//0uP3uJdjMiIvcT863po3hD1PHrV+nht35
 +RWyDhSXNaYt7yEdTiWukhgIxrfiLsgzGu81arWTo5psvKAnFpvvf05nWC1772Y3EVlSQ3FtIMK
 wy85LPOJjYeQKfCibpeFXPqYtj+DTEHHHUe4lO+9XSr86r1QmBM4GbcxOorbVpeaQHqX9zK1XLy
 9MaF28JWepAR41OMkUnWfFRMZS0NKw/WRRoJwGTrBiS/RwWtS0h3ED8Octz2S7Q50T2oUORM9SH
 ACMXd/6CGZxdymf9f4oTe2s5NIqb2SYqUo0TUl/Q7sZVcINJXYKBgJcn1wTSJ1OpP9fYKMsxMwR
 XQcJL1rCHxuDZvoKvToBwVDSZ3rcOjCqQ5Xj2tIzV8KHPN9kTo43qJQdgiV1DPXT8QitVtrV5XV
 zH8iS3AB6TPBNNRq9PjAAfcnQTFp/YD68MfFoRhi/92B9Ld+t2/pcTVBiI6XH3x16QVZprOFDar
 5IpX3UylZsYgc0FaQiazgQ6gNdUSenc0Jvu+Cb1jmN4M+41ziUQOVe2/iBuLduHhehhol4ZQF/y
 zdslNSIDnEjmeay9tRmmCJKPpN1lzCn1x/uAykEC61rxOeL3Xs9FWTUMHX235XlMQodSe04Cr4J
 ewjFZtt167cp/3c3dPEHQpm6Ba23XL/5eZU/SRfprggDZ3FD92BYqpJO+esBRAQaLWxGMbI1xyh
 wI5INwMzCtiixkfBbQd+pSR
X-Received: by 2002:a05:6820:1505:b0:6df:7512:951b with SMTP id
 006d021491bc7-71c4c7410e8mr524101eaf.40.1796942328098; 
 Thu, 10 Dec 2026 14:38:48 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:19 -0700
Message-ID: <20261210223840.3536640-5-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-cachetools: bump to version 8.0.5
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
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-cachetools/python-cachetools.hash | 4 ++--
 package/python-cachetools/python-cachetools.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-cachetools/python-cachetools.hash b/package/python-cachetools/python-cachetools.hash
index 5ea9aade9e..ac32db46c1 100644
--- a/package/python-cachetools/python-cachetools.hash
+++ b/package/python-cachetools/python-cachetools.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/cachetools/json
-md5  47a2c727aa7151a13981d8515c2bd51d  cachetools-8.0.4.tar.gz
-sha256  ce520d6f857f34d792847328f1a55f567650c34f86be6a99ba720330f14b9abd  cachetools-8.0.4.tar.gz
+md5  d4e8c02569c5a466b1df69c8b466a7b9  cachetools-8.0.5.tar.gz
+sha256  cc2dbc2ee6c37e275b479eb2d3600582ac084a2018c19d2365be32f039264300  cachetools-8.0.5.tar.gz
 # Locally computed sha256 checksums
 sha256  28c000b52b0ee27138a68ef778227e4057046e86b65f62f1cacb99b0cc49e0d2  LICENSE
diff --git a/package/python-cachetools/python-cachetools.mk b/package/python-cachetools/python-cachetools.mk
index bb17c7e937..03ea723a53 100644
--- a/package/python-cachetools/python-cachetools.mk
+++ b/package/python-cachetools/python-cachetools.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_CACHETOOLS_VERSION = 8.0.4
+PYTHON_CACHETOOLS_VERSION = 8.0.5
 PYTHON_CACHETOOLS_SOURCE = cachetools-$(PYTHON_CACHETOOLS_VERSION).tar.gz
-PYTHON_CACHETOOLS_SITE = https://files.pythonhosted.org/packages/23/c0/8b8604ddbcc52916e4ee0753b921376d8f56eb7788ed08c0e204a1beda1a
+PYTHON_CACHETOOLS_SITE = https://files.pythonhosted.org/packages/70/8f/a366660659cbbb76e9667021694495a74d4078074320cd6d757aeaa79fa2
 PYTHON_CACHETOOLS_SETUP_TYPE = setuptools
 PYTHON_CACHETOOLS_LICENSE = MIT
 PYTHON_CACHETOOLS_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
