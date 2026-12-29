Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE86606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bbfSRISv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiPED1v4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EF28480D4A;
	Tue, 29 Dec 2026 14:57:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P1uWZuOq7_sl; Tue, 29 Dec 2026 14:57:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1940580D4F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798556265;
	b=Hx1oENoPWSqx1zzHUwl+UCjpTWlu/ZsUTn2MsW+F7sP669IgQyqJ1INh1tJp5OwEa81+
	 qf/YKWEHjam1ujP4opDZIK/rMWU0rjS8JaHuBRIjETGMGO5MS1NzoB0hqVGBCg7wCidCY
	 VHh5odg7/YaWkcgGTWSU4xzgDCrtYlgOI2jFqLNIK/pRm3mQPVdDImc8hF/siwTSrGnv3
	 TuHlyVjiRR6zaC7nFeUFed/CqMvilCCiHJvhxx8I2WSidjWtDQuSySGL0OtHGrl2Y3KZ5
	 6QXmrMljLhWRGj1UeMz/+JCKqDHafVnb7cmAwgNpO+8qfp1AMg2PL1H7KnVEfBjlTXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556265;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RANybSLlQ2gR5b5BRW7hRovArr9z4rJP8Q3+uWxdgJ4=;
	b=XrpiUHhBPsZSJMbRVSYKYeUPUhv/ysAFo/cSU3jF5BRaPH5qlo612/wV5vAZRGErlHQS
	 Lbq/hMXkzPUGTEK1PqaGwQiNE+HkbKfcw4qTHlf+nIl8dNOMHF4Zt4ROhN1HvrctVgD0l
	 nUf/Iav6NWC03DAe/7B4WZN2ilrHU5PonhBhBQHiM5QgVagY8i+1Qp0qnyO0sFDdoTpJY
	 52xDxu1VkFAtbSh/aJlGVsCNHc8zr1t+jYH+m609LSV0b1lM0sX4OEWeYzedVvxRPlKJT
	 2h5byVXDdgHX+GMlsP+XFI1aiTMN6u5YXwicsh3pcIfv5lKIO3YkBtPEhdD/QtxvkJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798556265;
	bh=RANybSLlQ2gR5b5BRW7hRovArr9z4rJP8Q3+uWxdgJ4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bbfSRISvJG5zhk6eWtWy7jX7knEfdx+/RSbjiGZAVFrX8qx/l6HwE8rAcI/V+lXyn
	 10fmFoVAm6i97YtqVuSF2hAdQtTFE9JLmtYqi31zKSz885IP2v+ze/paRf3Q1Hg+LL
	 NpQoDLEnA/r4m3249OQji/7TNGJtF5N6CJE06/oA7zGhpd36SkzigmHxbjlxTaq5nH
	 w0FfdPxGSTtVaeEn7SL5AVqW0azA6Ztudsy7PK/eNS4NQ7fETO2XUOxj/YkHxh5YGi
	 pna7/DAgx11fWdqSnL3G0VppivQwJ7ja8wm7k0Ox0SDxdjuJvqkmt2RiL0uu0C6SU4
	 3OR2Y0aPjTTvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1940580D4F;
	Tue, 29 Dec 2026 14:57:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FF4C9D5
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:57:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9107F40352
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:57:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q45MmXlqYahv for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:57:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7CAE64034F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=mr.zoltan.gyarmati@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=tiPED1v4
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7CAE64034F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:57:41 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so57672515e9.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798556260; x=1799161060; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=h68o8x7S+e0HA3Gh95YhINBtNIOD0SArSi0+fqH4Ies=;
 b=tiPED1v4zGxYWcsjBLtgQsn27NEWn129k39ehtzVAcNIVeznBP8Bcd3MDjmT36Hp1J
 GSvu3AI+oe2WtZVpgJ2OIViAR3E/FRGXG9I/kAp3ba0ZqeEg5S1RerDmdF0OWW2nfDEW
 +jG06nVX9nyRyvETqv7A6s9n23XXJbx7S+2Szu8w78JoHym0XsYzPtZPHKi+yZDFi1cl
 GT0Mw6XxUh9mxjrXz85x/KySGbvVE9EjpmEN9GCTOvTV8+4/4NhDYp+l6fermxu99dPq
 VJOZPSX8rBXmBhUl+xtHUKCtdbgp0O7FVcJDImuIXK5EqqeH5S38N3Y8ichTRMXd6/Ka
 PVEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798556260; x=1799161060;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h68o8x7S+e0HA3Gh95YhINBtNIOD0SArSi0+fqH4Ies=;
 b=amrRS3r5lDmEi+sq65lpTpFCi3KiK4J+6WnNG89UX7IMxpUccg0M6pOoPtXdfPnYJg
 bCJpsIbosXEOIEXxS0vAj2Uy7SMHsIyL3zrXZosvFZob9UMHX1wWwvsjRrUJ71UGdXCB
 SGcRRb8xuNlj7mpQa+kn6hhYnv+mEEYeIuOgWpyyWcc5Wm7xwoxwuMQhZCUdAncdZxrB
 /t8SffEl7/kdSbVrklLWTy/4GeMtNb+OawibSRB/8uLQ4N6HMB9R5T+CYhDvF2mAcKA4
 ghShPIjs/YZuOjUJ4DVCx8/LH7sAGfE5TYrrgV/XdlFIQwwVGwQXcUS6SMJGLDYOH/i2
 sbuQ==
X-Gm-Message-State: AB4q+uGTQuh7r1fcIBidDKZcRl9AOHHxfrwekluwMwPGIm+85M6FGZ31
 P/kBXAKA+WbdJtwIuliyYdn19nYDclukEsGEPPJD5SX2Mby6a8141WhxJEABLvLK/vU=
X-Gm-Gg: AZFdTZdaggR+6WLshoRcpGq5SYyaZ4wACwiAZ65MsYZNOrhVvV5H+r+JP47HM1O+vzM
 0ymg7mZZxJM7OVMVtrOvnnVCudh7m7p+yb5Y66wRdCEziMArc+dZxbBA8spbYhfKJE/Vf38ayeW
 ayFcu8J7pXEsQBOB2EvUp/ElqtBKI1RlaVgJ88ggcpG9rE5NB+Dop+fFRs/5vjc3IUXYO8jbXWA
 xy1hY2QqJX2xDH9dcBbgtZhpZU3DOMgNx3tlg+kDNYP+QV7Vc0Y6wAyo5rVm/9eUvyhWNsWhQMG
 JYviXyF71zQM3WbXCaBXHvg1f7JneCR2yrkD6Ye9G4o2ZVhymRB6TPoaitUZRyAwp4J5/iqMWCw
 hDgEVt74NVBZIHWPatNxA+qH6S3IVwDv3yFfaXkcAekLzFZub1s8hmLJFhveDJ9Z/b3dr9zkjIP
 KRRNOa1BnxBycR1WnYpfZkBn49PL9SgK1OltAAnQMrb1yOMmCfAHGISpQi1jUgds7LiK4WZP3ql
 /vk0/F83v6G9t8nCxx256G1LRFiLi3DUm78ekbDSzeBgvwAesZYXbfgSkOK5+KPAVyLiLqX1Ixl
 yxtlH8S+txKmsNCkl13mfdxIHx14xmVp9A69qd6EzUzQfLM54ZF0ZYQwg+L9mYE61A==
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id
 5b1f17b1804b1-4bdcf8c07b5mr374397335e9.17.1798556259972; 
 Tue, 29 Dec 2026 06:57:39 -0800 (PST)
Received: from localhost ([2a02:2c60:ec62:10d0:794e:3133:719d:c625])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bdd83888d2sm446793805e9.4.2026.12.29.06.57.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 06:57:39 -0800 (PST)
From: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
To: buildroot@buildroot.org
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Date: Tue, 29 Dec 2026 15:57:35 +0100
Message-ID: <20261229145736.578062-1-mr.zoltan.gyarmati@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/proj: bump to 9.9.1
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://proj.org/en/stable/news.html#release-notes

Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
---
 package/proj/proj.hash | 6 +++---
 package/proj/proj.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/proj/proj.hash b/package/proj/proj.hash
index a0b42fe1d5..7c380f6ad2 100644
--- a/package/proj/proj.hash
+++ b/package/proj/proj.hash
@@ -1,5 +1,5 @@
-# Fetched from https://download.osgeo.org/proj/proj-9.9.0.tar.gz.md5
-md5  50ed234d73d68f7bf4378e9a020a40a7  proj-9.9.0.tar.gz
+# Fetched from https://download.osgeo.org/proj/proj-9.9.1.tar.gz.md5
+md5  76ec5be59aa6efb5698957767572b66f  proj-9.9.1.tar.gz
 # Locally calculated
-sha256  791a0610547eeabb17006cfd49cdbd2034f3240f47ed5e88a1031811f4e2bcf3  proj-9.9.0.tar.gz
+sha256  26b62002f5ab5c8b0ea77172b7dcff32e01a69b080e473f3a3b8bf2de5e23fc6  proj-9.9.1.tar.gz
 sha256  6a8f30793e877d32e3f88b972f0970a051a3b5a26cd057d3993cb51e21c43319  COPYING
diff --git a/package/proj/proj.mk b/package/proj/proj.mk
index 114f34b04e..65f683701d 100644
--- a/package/proj/proj.mk
+++ b/package/proj/proj.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-PROJ_VERSION = 9.9.0
+PROJ_VERSION = 9.9.1
 PROJ_SITE = https://download.osgeo.org/proj
 PROJ_LICENSE = MIT
 PROJ_LICENSE_FILES = COPYING
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
