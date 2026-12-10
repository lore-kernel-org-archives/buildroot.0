Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE27606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Cu7QoHj9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LjF+O7tI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03B6940E2A;
	Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 32Q9Q-hla7Jh; Thu, 10 Dec 2026 22:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 746E740E14
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942376;
	b=j5m/tTDvgx7yFELq6m3flA9SrGF7IoL9uhgg1/xxKhEb6iczSvCE4z11qAx9+YasVojy
	 /xOhVpaRmW2tjl9owpac3pAXkmXxGUtclAMp6CBDKS537gSy1H7e+rkkn/2YiouYsGZV0
	 bI87ol0gt/rP7NvCymDNB+g/sRSSRuTzKOUAlTBcMPZJU6XCaWO1UlnoQNtz9JtCuegs0
	 TJP68bDtigGTIyp8KNFra2Z4SujzT+upXr9gneBVZywd1R+4O3O0OLqZphIb1iUfyKpBJ
	 djf0JlCggQWqlHsU7YvPdTsvvNdN+SkJpbHTRdCE8ZmY99FYF/0zDmrOZhDegQEDtKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LpB2Dasi49YXQquZAHrurz51vlhvlifKMUt3MIcZ8/I=;
	b=gMSki8OC6ZTqVh3BEYINmRh0388laTE78883Kci6dzyfYLIdZF5ohKjN6Ey7gCj+7Pfk
	 NY69+4/44wa21hoYt7xb5Tw9Qvi40844PrI1rtA8sJcte96NxHpxCfhHtC1FGyEsoUMRS
	 YZlBCojl4J04SQztXarEBp1Dp0UwDVpo/Gp+I/j70wsrhoY+ka6O0lf5I8g8V0XZcndKM
	 NgU+50+aWOJ9c05t7CmqqHQoJtDwfrU2K6dQ54PQLFR/uzIiEQ+dUXUotk4m9gfLxAX7U
	 hL+C8PyZm3v7TWqhsnvZPO9wPOu8g8f0VaL8GJ+haO+EAVRkQgt6onuXXqrWrtjsYwA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942376;
	bh=LpB2Dasi49YXQquZAHrurz51vlhvlifKMUt3MIcZ8/I=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Cu7QoHj9rhQAst/LjQpET3UkT9bD33RmBtuJBoz2ehOPWzL+wC+/uwrUWetQBR8ys
	 i7p1yfomPdQgJhslh3mgBH23qpPDkK/46FHLc7+YDTKvyLv3ToqbIjD7qe9DlDMET/
	 l1MOofvnSuQyFgCOLHDaWCn2oX3ckRcwNeCa8UGq0QSSiWcEzPqrdd5jPlf9T5dGxi
	 YBndzUz1zC8U7FGnaiVf8hyBeStuRQmjvI23gpA7LidmpI0l6ce0gdJr6aBDBqQd1k
	 XrUgHkUn2gmJH0LWo1T02jL7gf/Q6MZTD1OfAJ6zVG78OdKwC7W3ISNZDwNQmLx4Ui
	 KrkhAFc3oDx9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 746E740E14;
	Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B46B3D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A43BB40658
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BBXlH2bjZsef for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AFF2240149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LjF+O7tI
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AFF2240149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:27 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-8470d7d430fso197570a34.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942366; x=1797547166; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=reznfqeoaEQXj6ZtnAMgZqdYIBwFnJm5HehdmhwqOxg=;
 b=LjF+O7tIat3n7qInI5G+IBpb3zwxMz3X4uIT93rO+HnQbZ+T59fSrXJMAFpnsQ7vMr
 M5au2ciYXecIAkRR+P6vVHz5lrYyk42yvL5NzLQ/lb5iMCzQwxkqI2fzxYWwBqhR35TU
 Z5PCnjyUVgBGgj0tb1MEaphdxLvCJemN4h6Q5V6yOO3GJgPCRu0wH95GGzxhLw/YG0D4
 Kv0JHI1UW91BIG1VIC9l4fe1EqnN7usd25R3fsaH4YrN/9DzocOLVVPgTsAD9j+aDiKo
 YeWjZqjEWETTUokeq/9MX3g1goggbuUf4RCbS5irr9Y2HC4RIPH9fj4jgYPJwZSUFdr4
 d6zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942367; x=1797547167;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=reznfqeoaEQXj6ZtnAMgZqdYIBwFnJm5HehdmhwqOxg=;
 b=QXpKpFZbb6o17W4dIuVQDtk38WfZtrnTE8GelxMYBG58AAKKer3MyaFklkXWnrHMvY
 VH2KKKmj+MeIv18jiVTxe/msa422bSyPoDdFrDSMm7amy0bANJqbppWtfcZBnP/UI5J7
 cAK3QZOtWtB0Db197LnsKO5DaPoRVPgBWQbLFaOAEfCCsaC9EM0hA+vVNAm8ra4iulLg
 VIumRmHr4Ow37v0Bwv67aeoSVdNY/0JyHojgqLHzeauQ8AQ9CkpOIJCHTxfIYCeyOn5R
 oDv/DpNIer/4ECWCM5cTvfWBtkmfY+u5ksIkQMk4ZeTt4nGyCsORh0ebPv6fXzrqRQPj
 Ojkg==
X-Gm-Message-State: APuU4Z96GtGGOrdPAt8S9xIIVnI4BeR4XPOKMpB7ltMiSIIrVp0KjjRA
 cIpqWs7gWaJv9TLPzhTWSjqzmHR1HCSQdayAbf+zH7ILjgq0uAMPUNpwQ/eqUp3EBmg=
X-Gm-Gg: AZFdTZeSQqnqExmtuDX0CwrQjqAYZ6hAe+YjiiK3huO2TYsuQhZgEcgFm3Lcty9WguP
 BpeOKnvweqAc4yIUezPYV/T8ZRVzf33MiceiA9nxas1IVSzSgNkZQCK1K/1+3KRgcR7/xaWsPkR
 Kmk/EsYZ82s8hufWBONXv1GdlSpvV4tlbN5IJEO034aygMoft8EgLz6LQUd0lPOlWOBa78vaM0A
 +MZlne6BACMAEK7yNa2QZuaOIE0UzLAjwXA6wiZXc8BVSmtb81K3YRbfvRCNg/+VqR+uKNefKw+
 70QkwKPMZg1+mHWHj4gBer/9sR+q4PydxhOAlTIBDTXGn+dC9Aq9Zbw//221q9EUuCEqeBnEVrB
 WTD9PUukoGGh991VCD9322LYS4iNEApPxdMAEvN/hMWttVwmIE6iql146l8/EULrCKKXqU4OUjM
 Y6uS9UubJEr/UWznVgi02wWtiKsfIS/zU3L5jJJqy7kMLO9KdWR+Sa4MCajQqmh3vB7oQvWTJCN
 YXRoZacBHzu2RI19qYapv3Jjpx9DYdkmQPqBWKMFoVAux6cz85YuYe0Cqj0egkhcntakmz0ZDZY
 V5sT4ibqkXmqlcN0za3buxDCHe5v6ghqfIuS7zY9vewXjXJACeXLZdQnR9kBcaTG9q1mmtgsV+s
 cvAV1cY62fE3fJupmyg+LHYGGwhLIHfloS0lqxRvVkMEcJRkJIuNH9TI7/IteRD9rioj+rgUQrA
 PFtYQaPqN2tSIuFYIIFdW8UUKR5iIKMiR2n8f2N0vufH0mSfZO4Zg31kEd3c+6Mup5QlyVb1d8T
 DiicxuEvRzWXBGoIZUSzEPG
X-Received: by 2002:a05:6830:4c0e:b0:829:8a9b:de79 with SMTP id
 46e09a7af769-8645be1dfe0mr1135969a34.4.1796942366662; 
 Thu, 10 Dec 2026 14:39:26 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:44 -0700
Message-ID: <20261210223840.3536640-30-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-sentry-sdk: bump to version 3.1.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-sentry-sdk/python-sentry-sdk.hash | 4 ++--
 package/python-sentry-sdk/python-sentry-sdk.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-sentry-sdk/python-sentry-sdk.hash b/package/python-sentry-sdk/python-sentry-sdk.hash
index 3c18244774..26b1759575 100644
--- a/package/python-sentry-sdk/python-sentry-sdk.hash
+++ b/package/python-sentry-sdk/python-sentry-sdk.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/sentry-sdk/json
-md5  334a923f0912b9795495ef8761123c31  sentry_sdk-3.0.2.tar.gz
-sha256  373f0a15aec8faccfac73bc5e2936224b3ed0802d4316065d418ff3898b9a2da  sentry_sdk-3.0.2.tar.gz
+md5  97e47e74d74200ce22f4294750443359  sentry_sdk-3.1.0.tar.gz
+sha256  f1c58b825e0399a75b79b624011ad68df74569c4da6b7095d938d5b04639668b  sentry_sdk-3.1.0.tar.gz
 # Locally computed sha256 checksums
 sha256  2a140d660f462812fa290bc740d04633126c5ec45d84b79b569e127b0eeddd0b  LICENSE
diff --git a/package/python-sentry-sdk/python-sentry-sdk.mk b/package/python-sentry-sdk/python-sentry-sdk.mk
index 295bc356d5..2377ab13df 100644
--- a/package/python-sentry-sdk/python-sentry-sdk.mk
+++ b/package/python-sentry-sdk/python-sentry-sdk.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SENTRY_SDK_VERSION = 3.0.2
+PYTHON_SENTRY_SDK_VERSION = 3.1.0
 PYTHON_SENTRY_SDK_SOURCE = sentry_sdk-$(PYTHON_SENTRY_SDK_VERSION).tar.gz
-PYTHON_SENTRY_SDK_SITE = https://files.pythonhosted.org/packages/63/94/c83bcad2118a98b6d4c2dd095323a5cc464f773531bbdc8daf4e8fbb3439
+PYTHON_SENTRY_SDK_SITE = https://files.pythonhosted.org/packages/0c/35/9e197be685a532adcb86a4cf7f791b2a590e072b9b65389429e5fdec9c47
 PYTHON_SENTRY_SDK_SETUP_TYPE = setuptools
 PYTHON_SENTRY_SDK_LICENSE = MIT
 PYTHON_SENTRY_SDK_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
