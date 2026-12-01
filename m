Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C850B606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HRB50PMO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SpFQA7Rn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9915E8101C;
	Tue,  1 Dec 2026 02:40:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LsEOlZuWJAjw; Tue,  1 Dec 2026 02:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7847780FD8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092803;
	b=JPCGlVWN+M/rrf5TFIVEC9DYBtrXlMRsa7lr1yk+s70gdkN93B5mB+rGUL20wgyZ+UYQ
	 rv2Cs0NttqmpydHZjxJq92tXnJ+P2h/GQ6fk/DiluRf8jXdfNAvOPW6dovcAX7nScvSUr
	 0yZKQoNW8QtGXlwfR+xO9YK9HZU6CiSwGq4GHHr1kNLXiQK8hTjD5s4CQoXJWW3fRfugH
	 DLi7AJMaZ89fnLH9iEW7xPHyLpy2u8w43nlCAG0ZByuejN5OnUk2RJlEa9dmBAW5K/1oQ
	 G0ZLlP9KpNjcHDpC/IK4vDCV2rJUgm1qc3MpaLGzQHyl85lPAujKpUnLQale5kXsYRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kbvFS8h8Tf7SItSXPgLJ9PfKkxmvfGncbSEFYsKI/ho=;
	b=MVTxiVta49+OBzaIozJtmOfqdQ2FyTDpoyM0JJvZPSMiZUMsX6clSWwSSMbJ/VcaH/K0
	 YKcotsR1fJCEdS7KUrJLRspSgVkfKGGEtkIp1nP372qfpXmWafj0WD7Rh/QGNn6rmAmha
	 N/AxyBY2U2EDQn6oy9c4zP/ztPddjH3xatmaBhsooQaCNFc1qfBVpIBREsxM9ZnxbKts+
	 foI/ZVGBBySnk89MExfl90aw8sXiQWN7DwOftXeA6MsBoyNAcYLhijk5mOlWHvUF/xS0D
	 HwF3b57bvwQkxRCygvuEAAVjVnQsNRcau4QMSaPv3aB2RcgAZG7RfpGlQRHcQz+qiGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092803;
	bh=kbvFS8h8Tf7SItSXPgLJ9PfKkxmvfGncbSEFYsKI/ho=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HRB50PMOM2+wmRS40tBR2/caccVRjfE6g6a0k1cygYII7brngXWsIle2eJ1d45+3w
	 6fyX8B2YWvH9ezUynN8KShuggZRykinyK9O+EAtHCHs0ZYwSQ/HJ4NhRLvR7fQAuxH
	 d2BHnseqXAKn/dEV8XEd7YAndWQ2KPS7xvgbANF/Fjpb7CH4/k9NTrFazlBOSRqwqN
	 71pWfQbC/7Ib6QMKqgz6luc8jACiqcoU+mm8LYKoTKePUVjqEEjurBIijx0vi+dZcH
	 OYHXt/64JENgFl6O7amKWNouHQHahZOG3oMQ4OMZNqz9mQAY9bm4Diu+z6v1Fw/8jf
	 9y5wzqw1lGlEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7847780FD8;
	Tue,  1 Dec 2026 02:40:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EA1F3373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:40:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB34740079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:40:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FXxrXeo3i8ym for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:40:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D1C5E40024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::230; helo=mail-oi1-x230.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=SpFQA7Rn
Received: from mail-oi1-x230.google.com (mail-oi1-x230.google.com
 [IPv6:2607:f8b0:4864:20::230])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D1C5E40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:39:59 +0000 (UTC)
Received: by mail-oi1-x230.google.com with SMTP id
 5614622812f47-563a0462094so5386342b6e.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092798; x=1796697598; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OhLU0lwnUPlkZJWDZmlPAoZU2KTmVQoLbIQHpx5eIro=;
 b=SpFQA7RnBY37xb73l3QUOQVansit80ByhAvu3A0nk11gWYTcwb3bLxVXgmysHgqVpU
 yX6tEapOg42jKOIefUz3JZuy2hMNa4wVIn0DzB7JPvVXzy43ChAHfGqoWiUR6wpZmWuB
 tV6B8uy48s5gtVru+9UF91NgxpRKWBvde8ZuBlLQW69x+CPCURqmxooRWhoHQL8i+GT1
 FDf6Bf7WGK5NUmK08lkzoqecL5CvD7pzxjFxNKly4MjIJ5Uw9R/+WveYE/1kt4RVmqZj
 zXLDNIohPMng65/Y93cXVYYy0y9s3MWRVIWCSt8gyOtUJj4PsOdkG10CFbS9cv0B5ccm
 NTug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092798; x=1796697598;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OhLU0lwnUPlkZJWDZmlPAoZU2KTmVQoLbIQHpx5eIro=;
 b=NKdWbq56kct/RxaNPjdhQydtd9ib6v88dlEc82eaBUWx0OkVepnEIEIOEOi/GE2ca2
 Axx6zqTQWlSk2uzKzruaY8f72bjA3yUcqRxLQ7UXofWsKnE9RjdwNRCkt6gOJAIMxiym
 MxZrSAGtW/vx0Z/f4QiZkPIB5SbopinzGIrDmznfSgqQJx5Fr3m3n9mXffH1LzXivKgh
 6qF+Fz8VjwMLwPqVV/O68XlPAQZIF9V7dVoaphc5JzrZCZbvhEoGhsbxhqjU/WYMnioX
 2b2xj3WuOkKfVmexLbMRTh7rzrBvwvybLQ4ktsvIeDSvdRp6kTo1cBjZlgrvYfmk31lh
 TPbg==
X-Gm-Message-State: APuU4Z8XE+AUwTwp4/IbdvDGCbJWyzbvjwS0mZuvADdHhxKKtOBOPjC7
 VVhrWdw+JdSLQwc7FpWL4Rauera0Rec+3fzrHK5IzhgfdUJ7NSzE7vfvIP43+XB5hbk=
X-Gm-Gg: AZFdTZfmp7JF3osLDZpzgdc0p64R9Y/Xe6Jj6P0jOItc5JOxsNEr7N3KbXTymI5Ie15
 DymjMGahuH8c3tu0oSF6AhO077kducnlDfHaF0VYFH20KL6fUTbYel+jTrBT08wYKDHmwqTIBXa
 rCQsoaHzAdX5thu9sGRQKgvbkHt9GZ3gLm1854LO0mGPviEvqba8CvcZD6kt0KzK5+rCUHuBYJs
 w01oIb2P0ua9uptyNZklC4CqgnNsaCkZdrc1el9OdjfMpWnGdcISmsf6Uu2ifPwLadjCxhkQRO6
 zvUYJb7uFgZyfK+S6XPM14aJIKX7nbt7fxCZIwTJJX82bFkknRaOGKYpx7yRw0ah4yDHxdvFtSW
 DU8PBEMVnmo71hfQj84kyhOrGqh+PZCbuLC+I6I0YPA2gMFHEJmogEc0Hoo6sgrcshj+H/wTrwA
 BP7vN9s7trHaBTeY0enjf2J1P2CwGVHg+gzPkSMB+60KogMgN5Y/spVMGA0vrmWn6/Ba5DeaQLk
 jeLDx7JM8EIfA8Sf05Ag/DlU9LtPTURqJo5//wgMq7CgRhJcUHtnvB4Tp9Bh3Q11209OcTVIVH0
 s0uYBxtkH5e2vJILvcrVDKYGcs+V+zF5E/gr31MCsW9DXgVIM1f6PNFAj48sZ24uDoV76RVGgvc
 dRLmL/2Gg/OMilog9tz3M6S4JslSeWOKdTEc9xjl8cIuPsMSVnzcjZ+TFua3znBsqZ3HGotZ6mJ
 4hE61wGnQsGasS2xchUAVXIivx8Ubcb0aGxVw3nBI6l2T2bbMSwY2CO+tEl/aZb9s0eAVEjH9qI
 7f3
X-Received: by 2002:a05:6808:198f:b0:573:7a6b:f33d with SMTP id
 5614622812f47-57a0ab2f9c8mr42938571b6e.42.1796092798612; 
 Mon, 30 Nov 2026 18:39:58 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-57edd22ba0esm733467b6e.3.2026.11.30.18.39.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:39:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:39:54 -0700
Message-ID: <20261201023954.1875865-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201023954.1875865-1-james.hilliard1@gmail.com>
References: <20261201023954.1875865-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-janus: bump to version 2.1.1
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch to the uv-build backend.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-janus/python-janus.hash | 4 ++--
 package/python-janus/python-janus.mk   | 7 ++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/package/python-janus/python-janus.hash b/package/python-janus/python-janus.hash
index d7d0ce401b..98f2a23130 100644
--- a/package/python-janus/python-janus.hash
+++ b/package/python-janus/python-janus.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/janus/json
-md5  7c8ec257be4e90abc47a7df47df88436  janus-2.0.0.tar.gz
-sha256  0970f38e0e725400496c834a368a67ee551dc3b5ad0a257e132f5b46f2e77770  janus-2.0.0.tar.gz
+md5  908f045abc9daf4ad72da67cc40faabe  janus-2.1.1.tar.gz
+sha256  da6197870a8c634fed91698b5fd9725c33b83cb693baabf264320d7773e53659  janus-2.1.1.tar.gz
 # Locally computed sha256 checksums
 sha256  8b177cccb6ddec12a9fc97bd49e7e2bbcd92464625624bd8bdbfad799ae606e9  LICENSE
diff --git a/package/python-janus/python-janus.mk b/package/python-janus/python-janus.mk
index 12ec7d6c48..548e731d06 100644
--- a/package/python-janus/python-janus.mk
+++ b/package/python-janus/python-janus.mk
@@ -4,11 +4,12 @@
 #
 ################################################################################
 
-PYTHON_JANUS_VERSION = 2.0.0
+PYTHON_JANUS_VERSION = 2.1.1
 PYTHON_JANUS_SOURCE = janus-$(PYTHON_JANUS_VERSION).tar.gz
-PYTHON_JANUS_SITE = https://files.pythonhosted.org/packages/d8/7f/69884b6618be4baf6ebcacc716ee8680a842428a19f403db6d1c0bb990aa
-PYTHON_JANUS_SETUP_TYPE = setuptools
+PYTHON_JANUS_SITE = https://files.pythonhosted.org/packages/d9/6f/f212129ac9beb2cc4a5a339368e499cdf62a4d5a5edce5050860d2914b7d
+PYTHON_JANUS_SETUP_TYPE = pep517
 PYTHON_JANUS_LICENSE = Apache-2.0
 PYTHON_JANUS_LICENSE_FILES = LICENSE
+PYTHON_JANUS_DEPENDENCIES = host-python-uv-build
 
 $(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
