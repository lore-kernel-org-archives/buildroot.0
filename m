Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF077606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Tg5leBWo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1oJi5uP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A863B40786;
	Tue,  1 Dec 2026 00:20:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DdGcVdbThSML; Tue,  1 Dec 2026 00:20:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C45314077B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084455;
	b=iTt/92Bpm735+POYMGY0Jmn3pXQzoqEW3ahQ2nSWbwXQ+JXQNPBtpd7p1lTsoIjkjHpq
	 uJkulVYNv0KnyXbsZKVnKPQOIvBYSbaUFwf0wiW5htHeZxSzqfAKa9tGZDpjrCwO/OHE+
	 sDNuQANJ0RxBXFtUUd7zmA430NanVh7zEFy805DMdgQERlmygwxIEzvB9InIO1U2ppN3j
	 OGDXppUzHZyEcKLL0vsBs6sYV6X5ohYlsTRwfoEUDGqhnmKwc0A8pbhasRB/2zmpOkY4W
	 4zlzE/OWz4FXc44oVQSliRVZYRADvE3+yHdu2WNQv1+ZWkt0pDL0eEjD8sauWgQpQGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=I1b5Gszv7ZUkfwFR+wZxUACdT1RI9LKa8vMG3pZp6A8=;
	b=BlX21ktBGi1eL6f6pCalEwB+YyRSeOviTPMXCi0uwSJUw/TgVRJut2ReKN/pjHvzA+wc
	 Uq4PE3Su9fWmC0DWAnUBeHEmzJ3w8hieq4VsnslgZr5uOd0vKmO6RIjihEV0FnwXUpK1J
	 5fTqnovxqPQD3rIIaZ5dHEw+USJRsU6/hrFlAqNkxe3YfUsnVPUBRVlaTPlimeH6xAAfO
	 sOGDCp6kaXDAqdmCar4xpSCzWhiT7Yr7H0ugSVr/TfqzoXff84OhR1gSRjMYJDJrsA4aN
	 RjPE2diOUg8BwNcnQNaKbFTF5775/f+L1rVGjvnNtRxf4f4MT9+Xz48ZsHDlFgav+3A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084455;
	bh=I1b5Gszv7ZUkfwFR+wZxUACdT1RI9LKa8vMG3pZp6A8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Tg5leBWo48M23jrX6j5XHpwjLbbFuAYVgHCI1lrrepUVkGQPTiS5vTtdG9jbCzorw
	 o5h9DuWHU5AB6RaVyUVBghrU+Oo4s7HPh3KEyu6FKOrz7CoE98k+eoCWbg1bPOEyEt
	 +s7J6Ggz7xfC8o4zGdGknXUO0CFXyQvfo9UiZuddrCNPC786xfWkYxDcqcOmtid7Rk
	 RfS+5ONgjd6r1m30c2wA10uHQj7Jtp74Y0Os8d4frBXUjEqKvRW2Cay6BBNr/QSZ8f
	 uSZNolicifjSSDzxT98/AFK+/O6GvLlP0kwKvX+Z+clLga4w6WZSYdpKH3LURL+1pV
	 5YvwvyNyRNmaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C45314077B;
	Tue,  1 Dec 2026 00:20:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E37DED41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CD829607BA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CRHeQIBKkzgK for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDD53607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=H1oJi5uP
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DDD53607D4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:51 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-71b945cc4a6so2533559eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084451; x=1796689251; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=12nQ9wPku6m7FCqQ2aq/wlGvaPYeISuzs0kxiSceHAM=;
 b=H1oJi5uPnDc4CMsshZzeqKOSTOhi8r8MZFG1vgTdD88FqeTpmPnDb1hZ1pdBi8vtQp
 wJjk9/sYZcvJsV1Llu6OhF4zLTNl8N6jTPKdElrghTHYapqfh192kH0I9Quot9ng3/B5
 QtFhbvajBUH1ZRq1c6HkDn+SI5z/Fh8fE4BrS0d8v/zo0kOYRlcEHHdhGhbVW8jAF0uf
 BeT4xujpt7Ljj9YU+MdjqzbPvOnigk0OhYxXVlQYiyXva1mSc2hXvsSDEBP9g9OXoz13
 22X3eSlLra6sJeCcyNxqsIUczVeR95pAO6pwUD4gJC8f99Oiba4cCEi8aX+GLMMR+hcE
 oe0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084451; x=1796689251;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=12nQ9wPku6m7FCqQ2aq/wlGvaPYeISuzs0kxiSceHAM=;
 b=USt789Kr6F4ZK1/y8u9ZO7HMiH/LLxhBtc4LuoPjYdCNcGVLv5vDOgs5n1mIy+/BHZ
 LXDVUW8+aDAbFxmPDY2yKUhypL2f478TVSL44egH8Zz97q/mnUHHHkNdo/Eprj3eaHjw
 hUP6w/tHix3+4rYmbVOHtePzWg36tsULQwAuozy9ofaeoBwbl3bG4lhSxJxsgYfH2BwT
 OgqPjq31CRT2yAL/aeC4OKgCcnt/IMCSfh5pi+lYXHbTZP+PFnhrY5MYCFghRazmnvDI
 sT+TDQXHIQWW12cRMb/7/sTABqxAeYFy3Hxy7He5GD+wcxm0ITaF1mTfVr9W2Yibo6Eq
 MqbQ==
X-Gm-Message-State: APuU4Z8PLNaEnWCUjdkCsgU7hOfx7BcvewUb7bzdkdm//AKq1x9bD4Xu
 c9KoNjRcLKco6lxUBxpMwbwQIGBUtfxFpvEFivmapeYAYmslemvKah9qCXhlgDbm
X-Gm-Gg: AZFdTZcAVr5Q45IcqmOWojMzoyCpeFBqoj8bjryCL5z52jMLKXL3mbtKPD/Xd9mb2qo
 W+ACo4LOJvF0pQEAcY6DHgtwcxvRgfkUwsXvoRBzfzqlCtWPEd/vo7/h+yeE3+AVzi1ZHyWxNzM
 xdvscvAAcNfkSeFTbk3B+xioptM18VJOqXKOACX93alJTV3T+qNWRwtRkEX0fWf/KFJ0J7FhSjj
 4npubcYT+N1qCGHGwsVhlAniGwCI1lwo0JivcNeKoCaLjV7xAfWh5SZ8VEARSun7QeFaAdXeOKz
 3A5cifd9SsgM4WQwZBXkMwKkA+/mm+iO8Ki6YGib8aQfRhrgraQSTzOuaFuYnDPKdJef8oBtoqV
 V4RiHneARlNMrfevfB63xCa9/UcZLR6QaFIvilvlvGYfNwlG4IhqGAhdixVe7qlYmyGbiihiq/S
 x/eokr9dMO69QlstACSY8wz4aTcVqiCapDYTdirF39gL9BtwDCwK7lYaqDIb0zuCumZp2ROluqq
 o/4ZtKKqk7kdly/yPyv1R+xq0D9TC+LKLDB7E2p5dcVGh9jHppuHUVMwcAGWkGWm/R7Tv1PaPPX
 46gQNMCQVBK/y/SjonJ9Ez6QbFQsJpm1Yk+4rQjwMl/yWPFZlZ4Prpx0m7Ke4KZAB/pm8gMgdQN
 tSuKy2/tThsj3bh9Ns2b9NSJKMDKUhiHCVm840k0/qWmryynq0eGoxRNru7ieO9MZfuSYpWeUx+
 7xsyXhAb5IHEMi7nuldxm2e9r8h/6aVluDN9Xx5bB6PkKNFhqfLYDaPa5LjhGlw4ZfYnUq5Kprn
 21nDKRJa/X3x5ld+9sRuLiapQ==
X-Received: by 2002:a05:6820:1396:b0:71b:7929:cb62 with SMTP id
 006d021491bc7-71b7929d4afmr17322179eaf.27.1796084450780; 
 Mon, 30 Nov 2026 16:20:50 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:10 -0700
Message-ID: <20261201002025.1461003-14-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-watchdog: bump to version 7.1.1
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
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-watchdog/python-watchdog.hash | 4 ++--
 package/python-watchdog/python-watchdog.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-watchdog/python-watchdog.hash b/package/python-watchdog/python-watchdog.hash
index e40ec46caf..e2bdb53d41 100644
--- a/package/python-watchdog/python-watchdog.hash
+++ b/package/python-watchdog/python-watchdog.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/watchdog/json
-md5  e58c49ff618f1c9f93c760a8fad879be  watchdog-7.1.0.tar.gz
-sha256  d3861e255416f49a1384474cb2efa097de165fb330d4c5432ce6708b509ed922  watchdog-7.1.0.tar.gz
+md5  d68b183e2b30c4664e7045e33dc9c3ab  watchdog-7.1.1.tar.gz
+sha256  d7dc3bf0c3417c002ee976e958479c54d8ca18cbb3532fadbe69511fa389da15  watchdog-7.1.1.tar.gz
 # Locally computed sha256 checksums
 sha256  8dfd87df299f156db7dd6387dd025f914568419b10db3e074d224e67d7621d2d  COPYING
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
diff --git a/package/python-watchdog/python-watchdog.mk b/package/python-watchdog/python-watchdog.mk
index 7af9f36341..cb5c79a372 100644
--- a/package/python-watchdog/python-watchdog.mk
+++ b/package/python-watchdog/python-watchdog.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_WATCHDOG_VERSION = 7.1.0
+PYTHON_WATCHDOG_VERSION = 7.1.1
 PYTHON_WATCHDOG_SOURCE = watchdog-$(PYTHON_WATCHDOG_VERSION).tar.gz
-PYTHON_WATCHDOG_SITE = https://files.pythonhosted.org/packages/e2/55/087e45c2a3ed8223bc9f30d6b65f051de35513cfc30c989c2b1a14bf862e
+PYTHON_WATCHDOG_SITE = https://files.pythonhosted.org/packages/33/d3/38e18c9559b96fca53df98979e72cafcd498aba41b57f0830fc31008ffc2
 PYTHON_WATCHDOG_SETUP_TYPE = setuptools
 PYTHON_WATCHDOG_LICENSE = Apache-2.0
 PYTHON_WATCHDOG_LICENSE_FILES = LICENSE COPYING
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
