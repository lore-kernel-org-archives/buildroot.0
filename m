Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567F0606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 00:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V5iQUHWQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4jl3CPx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 359C040C27;
	Thu, 17 Dec 2026 00:16:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k0hGiYNtMSee; Thu, 17 Dec 2026 00:16:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2B57D40CC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797466567;
	b=dw9JfZYEATeVC0AK7QMRmiBi3YNPXRHRe7lhwVrHI2Wzboi5agTgQy8fQXJlHaICgGgT
	 SRznkoijpZqil9TTDa6eEIzvQ18vnys3E6cJKfMdHHIx+guV5quvr1FSujqH/lQNvkaKv
	 iDZamjYESONrJkcxpJ+gGuuVqVR1ruvJR5gqYkeVK27cqNjdgClDGE8nNl/bP5/bXB8Xs
	 G+4WDyZCXxdXcnCJtC0rrn8Jzr+p4wsVfMGF675/+W3w1DZa72rtx6ezg/MOp5Errp5JO
	 VJAdX+IbUBmZs/JC1T2RmuRd10Pg55MZpHj8R6CBMMqAk1cvlTmva9ZHlM1vUklGtoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797466567;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OKdkfeirx0eCAk+vE0MR6YzmXd2xgUauql5HWsQjDTw=;
	b=mi8+gggajzfSJ36GykHi70knegi/i/ZZlYdnbq9GItr0h7RvvRarhQJ9ELvyROZcpftJ
	 ohqOY42Gd47aRPsDb1lbo+nRVgaoqW3VdMZVueOr6oXIxI4GbYjhDTwWWacth5UOBfdSC
	 TVblxr3LBfsOy0vg3lsHY8bWaHpf2fBrhou4EoYy5FKuoNCm0p2vFiWR+hGPeCU5nGxys
	 pF0zpaRV6QWmqZ/KPPbpGcSOkFFEB4LAzJR3kcFABjbxT8yeXHZJqY7GwRwDONZlPzTaM
	 ZErcALg8dNXIue/VW+al/T3Et5R6vWQGeOdwoVxBTuv9u8+MN2ESCQ4UlQvxOFTyxDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4jl3CPx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797466567;
	bh=OKdkfeirx0eCAk+vE0MR6YzmXd2xgUauql5HWsQjDTw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=V5iQUHWQqio6JjJMIq34U//3986o2AiexmjKqOEiXA8gQHybQHZSkc+PHWxFKG501
	 ovNg4waQXkRJejjL+hgnBYKmTenNJ97QCxMLmNlu1o3EPWrAOUf+HiReVko4JwskW+
	 n+4ANYTeh7Ob4b84DPMT+kPekwc4dK4/c5mYPJ1ojJQUdHbEN6EY2L8Su9MK1JGNs8
	 TufH67xT/56vbm0i8qNcyrzCyl+Xy4LxHglQ1pkSRWX4gXdE6HsW8Er0aEjN4p0oGW
	 lee7VIZZotWUdvWCokFjHREEcE5Ua6pV8+Nhur10sJN3G72iuQfa+wbekhvf/ZeseB
	 2oEOopocDXl8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B57D40CC7;
	Thu, 17 Dec 2026 00:16:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5A8D1F3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 00:16:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4C1F440CC7
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 00:16:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m3dH6R09xmOo for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 00:16:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DFEB40C27
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=mr.zoltan.gyarmati@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=p4jl3CPx
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0DFEB40C27
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 00:16:03 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso395184f8f.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 16:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797466562; x=1798071362; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Du+3RrNkJbKYw85RUrUf4INgUYStdrKbntk0FIyh4hY=;
 b=p4jl3CPx/3qOABKCxmeliScVb8ucb1mf4oaez9R5voypupO6r7UrJvwLyFoHEn9uA6
 TRj4jwZ8QTpFyoekaI7O1+ATxikjW/9aLaLzGgojRUvCs1FXsNb6oImdjAtFPUbRC0ZZ
 h6aApAhGBKoOunhkt4xcnPIVYUslKom/i/0rXD7qQkRKj07GbKfKrVf79cNLKZ69HWo8
 YD559fIpHfMczDJp+7tjKH3ChjOGz6rGsoczGwnS4LBNsTz+jYXPVme8DasDtoKFL7f9
 XvST8waH3nnQ9AeXsZKwG+GkxAS20TcDHFoES5Qzb/cog+2shzTUViu8Hso8NIR4FVot
 t5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797466562; x=1798071362;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Du+3RrNkJbKYw85RUrUf4INgUYStdrKbntk0FIyh4hY=;
 b=eMjK2CWgfUJCMP3ojwOmwzAP3zJchC+KYBHSw8mtMJ55v0KKnBrTR0RnqFoDZUNshY
 WqjVxFXbQMJJfsvahZmxDx8BE8D9ajInOacpCjw0vM1sbXqi97vmBZlQ1r6eVvbf5nwh
 FkaWReACKfz3Q9Z7/m1Db1yMmoAwFtFh6Osa/bvww+bRsW/vYRmboCeLF4vH2lA2qV5s
 gOoPw4IedDzffCclbz/C0jNq0Mi9+LCg8U0VabhHzLoZJ6mmGumsJtF/B8dCmlR6M4E0
 ZS4p5IFwulM3i08SWtveYu3XLz5Yx7YTg+2n2wrjfGwyo+lHyhbTOst7rS2hCv+h8kKL
 h/6g==
X-Gm-Message-State: AB4q+uEcToRTNlvZx8sqJwVWzBVRkrVmqo8bMJ6YLcyT1UZn3Zc8RhoC
 DXwTqnYJNWW6ohWL+ZzOg11ZtFX9dOPrX9FcIP4Orghn2p7BNKqark32dHc6onx9
X-Gm-Gg: AZFdTZdB0v7NDFsJ8Tf83GhC9VH1H9pGxCF3Yz1iiC5KcDzlAvYWDaW2peFpzn2V/W2
 XxBISoUjUDbgPC1FHBVtcHvCZ7QA1MEIdVw6gHEJg1WpXqJyD58luhAjpRBdd0AUJ/Veykw0+U2
 w1A/4gUQZF/HwdvH2KSg414Iv3qiun88W2wNnM2Esi/Sj+4PH9Fx+PVwzOY3lbSC1wJ8ratDcyP
 Gyj8U0jF8CKQH9h5iEfL92ihsg0RAuHz76tdRyUYOr4K3L06h6K5NpSECavVN+QA7NFzyRGiiOY
 OgvLdUmUIe8vs8PdmKKNJQniC0vYxaUkCAnBvbb80v/mVAz0yoUQa1p4Wcdl7raiYqtTP2gnyp+
 vNsoUvFo15BFT8PQCjiCkIeJ135bmOUzLN3fNxpFe8vHT3I2rp2KkdyANvEDjGxgro4+VLzrq0J
 O2OrIZRlQC956mzYxohoG7KC9zwpK3qEQMAWJI+eRDYTRiBw0USvHe5t0mRpvEzhGGyx1MaPyFw
 j4UhR3ycHo+nt2RLnYF9+Mf7mXaf+31NWlcIGMOBXAtriFs5ShVS45evfSRj/yg6a7QyHMnuxoQ
 bbVklWDbYv/NeC7K1fwvCD8Qq0vfPyK3bSOV4D5rEUy7vVhL3WkvaqNP97hf8QlHPThxqS86QW0
 T9rCfeBHKJRYGCX77EAfG/gEeIbaQwQ==
X-Received: by 2002:a05:6000:1d2:b0:4e5:3ff8:841c with SMTP id
 ffacd0b85a97d-4eb8613a986mr3132931f8f.31.1797466561512; 
 Wed, 16 Dec 2026 16:16:01 -0800 (PST)
Received: from localhost (254C253B.nat.pool.telekom.hu. [37.76.37.59])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4ea5c7f27bbsm8632451f8f.48.2026.12.16.16.15.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 16:15:59 -0800 (PST)
From: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
To: buildroot@buildroot.org
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Date: Thu, 17 Dec 2026 01:15:55 +0100
Message-ID: <20261217001555.369308-1-mr.zoltan.gyarmati@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/crudini: add dependency on
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
("package/python-setuptools: remove obsolete wheel dependency")
host-python-wheel was pulled in by host-python-setuptools.

crudini still lists wheel in the build-system requirements of its
pyproject.toml, so the host build (host-crudini) now fails when nothing
else has installed host-python-wheel beforehand:

  >>> host-crudini 0.9.6 Building
  ...
  ERROR Unmet dependencies (checked against .../output/host/bin/python3):
          wheel
                  wanted: any
                  found: not installed

Fix the host build by adding host-python-wheel to
HOST_CRUDINI_DEPENDENCIES. The target variant is also built with the
host Python interpreter and has the same build requirement, so add the
dependency to CRUDINI_DEPENDENCIES too.

Fixes: https://autobuild.buildroot.org/results/f5ac0efea013644d7346201ad109c7e3fe25c96f
Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
---
 package/crudini/crudini.mk | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/package/crudini/crudini.mk b/package/crudini/crudini.mk
index 2f59b025fb..54e0c13692 100644
--- a/package/crudini/crudini.mk
+++ b/package/crudini/crudini.mk
@@ -7,12 +7,15 @@
 CRUDINI_VERSION = 0.9.6
 CRUDINI_SITE = https://files.pythonhosted.org/packages/54/d1/0a363fbbab0aea9e27dd981a602efaf514c45f4fffceac3906274e0425c7
 CRUDINI_SETUP_TYPE = setuptools
-CRUDINI_DEPENDENCIES = host-python-setuptools-scm
+CRUDINI_DEPENDENCIES = host-python-setuptools-scm host-python-wheel
 CRUDINI_LICENSE = GPL-2.0
 CRUDINI_LICENSE_FILES = COPYING
-# This is a runtime dependency, but we don't have the concept of
-# runtime dependencies for host packages.
-HOST_CRUDINI_DEPENDENCIES = host-python-iniparse host-python-setuptools-scm
+# host-python-iniparse is a runtime dependency, but we don't have the
+# concept of runtime dependencies for host packages.
+HOST_CRUDINI_DEPENDENCIES = \
+	host-python-iniparse \
+	host-python-setuptools-scm \
+	host-python-wheel
 
 $(eval $(python-package))
 $(eval $(host-python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
