Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50682606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bQHkVZgl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAhFxuzu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2B3D440778;
	Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LORZTZ9Dzmbf; Tue,  1 Dec 2026 00:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4AE3E4076B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084448;
	b=oUh0avsOqFydbWVliAqlNAxw/lps4a8F7wPhI3pkt6T9mBB6DQfpD42vluG+hTI6HJM6
	 kIoj31hsPgl2a4Wfew8s4llzJC9LvaK9bpexkD8mLw8fS4jLtYPYMui4KIREaa3r7ee/C
	 2RggSyns9vvUpC4R3jQrkWOiIbAO0utkSI4XSa5c3LkJe9h/y/e8I4id4s8DKgKgpAltz
	 +RoE67itYkD9t0ptaI5BOoZSXd94tlWYEGHKXF+Bn/gcG1YEOmlwrKdraw7df3sSNGFlv
	 EpEIbuUkoNBrpbjRqkNqxXy6VDcBFa/daxYN2acd+4AbAM6zKCQQE44K+t0GhYAIcww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=7qmgE8qfJx/BD0Dx1mZueX51v/LpCiAMsPfltAJe31E=;
	b=WQPD7kZmAJ3wIkpCn0Hq7HMGxZ/ImbKJpU+eRkKMPLFm594JrAe1HPEs1mEC9GVYsdvi
	 TeO9EEFIV18Mt00Zt0nu4c565cD2w0T0tKfBwqoV6xZQrzYZ7XUxsFpENAg0TSg0AgJX7
	 MJJPWH63N+XIcQR0pkCxMoILwnfixDafgqNYQ0Xm94W9Ap2xD8PzrvR8TGbiQph4u+5/U
	 cGtQ1s2RUYemRpGJAqpd6sN6T4Ren4JomblkwlAxCBE2LjmXZqbLghD2lmE2pKsQMUFMO
	 gWXnoH433JO9J0oaPa5P5caM1Ou3shtCLDAY+ksrku/yutfNUcLs/KMwwg6IuIoJtIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084448;
	bh=7qmgE8qfJx/BD0Dx1mZueX51v/LpCiAMsPfltAJe31E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=bQHkVZglQMYA64dEHSfXmpYPhz12MkfmA0Q9NtcAleZZd6Q/MchEN9+MQfhVra76O
	 JW9PbPh4Kmer9tR1rD1dUyJLF0CfPxmknqkanP+3WJ4bRv3tPYtLX1fFoy5jS6XUTw
	 bIfF8/jpBz0g6NVhpB+V1q+5dTe9+6ua2vS4ZsXxl0ew+B0OF1Jsqi6gtQXZdHSg3d
	 fgRxDRQ/OMg6PwzyMYYHcfI5qCZFfhG7YnWTsP1dS9f++KkhiZsLV3l7jWvq+O+Qoa
	 jDVCXcEqLq9pQAiL2su2GVvgKfXzBLa1JVIqEGH/+D+cd9TdTYyNiR5Kc3WLDT2h5t
	 eS+uBe/GCqmmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4AE3E4076B;
	Tue,  1 Dec 2026 00:20:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AE06D41
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E20CA4009D
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6_D4ooXCjTeD for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F25D540079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sAhFxuzu
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F25D540079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:44 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-6b1afdf5196so4374146eaf.2
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084444; x=1796689244; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tFWzXn409fTjoASpgIZbI4H7BOI50DJcFvo2g05YxYc=;
 b=sAhFxuzuuzSLAi3qrxi6tCoJPuUvDppgHDViKv+cRLQhFyNS1AXhMxgGM6GdbG6dF8
 Jws+YnYYCDXkAnLFH9NK5TpRiaDJ/gXOiMfNVEGItunV1UIsJB6CL53efcJEBnFQXZec
 D8wFg4BUFrKfpVfgnUo6PQFG8Qoqt827XzA3NPKVQQjw50Umaqu4jKwXL9Hn9XcRUa69
 njoc8tiuR6c4nKM50U6RFmAi9vmPzQG93Jeo3TQqWHz2gzZfa3QLFEt4nG5Baxn68hX0
 wdsMJf4oJ3mVxJkXs/+7EieYIhWmqS4rKVUbgLtPGw1DKv6bVY57hzNhmkeP8Nas6rsF
 c3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084444; x=1796689244;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tFWzXn409fTjoASpgIZbI4H7BOI50DJcFvo2g05YxYc=;
 b=QtzD23xyoguS5j2bR6VSY7nKrrC8A2rjNYSROCbIsCDuN1u2IPLvrCWHGBveGIaXYW
 Tl7vBVzldqn5AfzsZtPAxgMFt+w1b9qmFBKWp0Dq5A/ZkoOeLaqt3j4NMRpGJB6I2tcZ
 b4GsDnFu8ZFVw1w1DUtLGB8iJMrJ4zQvSRN+jauoRa7Vv2A+CERA3WfhFxQeEIqDz/70
 mg/yGcqsQbrCAGTDLAnT60qXuDRtP7TKg6iRlUb0+kXzo9lQjGJ//JjOBqJh+wjmsBX9
 MNQS4KZuus7l5Ud1tfxmAqcjhnjQD6n+sZkJ4L54c+RWrmzAUrLJjC1HXoWRpyEVy4bS
 UA2w==
X-Gm-Message-State: APuU4Z9tBb2HLt1FQh6+8o1cwFBcGTSuP48M6E3yNXMrep4y3OajHLCX
 dcKirFN7RVsOhcjKaOmM4Uk9/1UyohA9JZfon82xe2O7rINQtAYtU9TEz/c9P7Vn
X-Gm-Gg: AZFdTZfAPvt36HuAqwcmbrvQlcwyK/ia7Dz+7kHaCxEGDZULgbynorC4u91FOB0W0t0
 nQ33Q635TrDOb9PJHb8YexbVgtfkhdu+gzphO+zi62/FCVL2JIzjDZcMG8Yi+0Kk6mNCMeWa0G1
 XoKpc5uLbbyqX+nI3OkWJLjRHxgKPKIekZ1nmIi8KfxPBotHn0j2sAg8R06sQrylnnHTtK02Wka
 t9C0NJMiQ5dlJATNWOI71BH3qUZ1rbhoaeDMdUuI2TJ/kMQf8COTp/ImfhEFAUEhEkote4rUf2U
 EN6ugbXQWsrR5PcEnCQhRgV7lF96FB2auzFoGMCl/vsxEt83ZwQyNpOkodNrNfwNIfiZH+g4S5+
 y+sz0n1OzD1bmVjOQf62IAmynOdt6tvG6XZK0uaYrw4hGls81L6n8OUvp7hOq74GxctINmYQHK5
 ps+SHj6R1wFLOFfIhdIZNg5SSphQ3duqvijxuUSv6fgSC0WK8s8YZ8wIeojyJC1nXQXO/ChhQ6D
 eoS2g7fIzL1tZi9gYk6RXxoKrNNToixz92OTtF6SbVcg9RFGv/0s9eNlHqgro7l7INrY3nzn5mj
 AttQ5ACMQfLruNd/EiNDiWS27tNMk1m5a7lt9BCTX3x9avoeXLoLS86UJIFF2C7TPVNeh0Jg+Hp
 in6FWEWAETLlDSTboH+4UGPbE1vvtLFyVBsD0iSmRVtgQVDvRd5PtlrkJ9Tha6KuAfkj1NO+STz
 DdxdwsjrJBirX+HzS7KjJuXOVMi4uggAKEnH1+LU+tQCiB4itV452RfxizuUxShbE6axx2gtY5v
 ldx
X-Received: by 2002:a05:6820:55c2:20b0:715:2954:68e2 with SMTP id
 006d021491bc7-71b3920fc58mr20285781eaf.4.1796084443762; 
 Mon, 30 Nov 2026 16:20:43 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:06 -0700
Message-ID: <20261201002025.1461003-10-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-texttable: bump to version 1.7.4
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
 package/python-texttable/python-texttable.hash | 4 ++--
 package/python-texttable/python-texttable.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-texttable/python-texttable.hash b/package/python-texttable/python-texttable.hash
index 880cc725d8..82f6abeceb 100644
--- a/package/python-texttable/python-texttable.hash
+++ b/package/python-texttable/python-texttable.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/texttable/json
-md5  898e42e1a4bce44f9aaba321e6099725  texttable-1.7.2.tar.gz
-sha256  dc16ea6b35fbf5291ba6ef79d79e37d9b3ca6acd7bae3ca3450488d7c2e19c99  texttable-1.7.2.tar.gz
+md5  039906b0bcd142ded0fba145941e8e10  texttable-1.7.4.tar.gz
+sha256  b5191c88819aa3a6ef1ffdc22cf80cec773692aee9368a8f44f3471902cab9a0  texttable-1.7.4.tar.gz
 # Locally computed sha256 checksums
 sha256  4ba7bdab54504a3bc44eb33ecca873a26a63ab902822101a87bb46235da63594  LICENSE
diff --git a/package/python-texttable/python-texttable.mk b/package/python-texttable/python-texttable.mk
index 221fa4fc7c..a16c2590cd 100644
--- a/package/python-texttable/python-texttable.mk
+++ b/package/python-texttable/python-texttable.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TEXTTABLE_VERSION = 1.7.2
+PYTHON_TEXTTABLE_VERSION = 1.7.4
 PYTHON_TEXTTABLE_SOURCE = texttable-$(PYTHON_TEXTTABLE_VERSION).tar.gz
-PYTHON_TEXTTABLE_SITE = https://files.pythonhosted.org/packages/03/19/9590fd39a668ea0a0869493441fe65852246a3ec67616877baad98bcb039
+PYTHON_TEXTTABLE_SITE = https://files.pythonhosted.org/packages/2b/5d/63c69882e131661495d393de1f004cbc84859eeed22b8c4bf4c9461429f5
 PYTHON_TEXTTABLE_SETUP_TYPE = setuptools
 PYTHON_TEXTTABLE_LICENSE = MIT
 PYTHON_TEXTTABLE_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
