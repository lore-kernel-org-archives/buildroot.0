Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E92606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ilupbt8L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oi/sYpNW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ABD7C40779;
	Tue,  1 Dec 2026 00:54:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nJEBt0f8ZYth; Tue,  1 Dec 2026 00:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AD7AE40599
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086478;
	b=ftzsZKAcrkau21XmqKg0izTSyKikE4/YmQ8WMMjAO1cuO27UYspJGpNiPAJ5RqebGElu
	 BYAz+m3IkDPFESwv7IIjHqm+0CCAz4+Waj0gTmJumhHTkB7PuHEm501pmBw49nwmnLEvA
	 Nvm3CN/WIJUZcGzAf0gsGPKCleWYkAtsEl1zqalDqMiwBMdsM/hWPBKH++OA2xhy1FjJ3
	 c06RUjv8C/GRZOojid4SM8SdMht7vvRPcEQQvtS9Xqf39yCS7BlekLCoDkKVo4480aiCB
	 l31bwldL2hJ2Gl8O8rx5+oSQrr8CP6A6OinNB6aLIZK5E3YlvLMy8AW+hZiqemK143g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086478;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=y167bKovLQbmOAUOhXj8UHjPCtNv55CZR1J3ktprK9Y=;
	b=lF6h8NbjC1FiiVtV2hu22Rm8k1F6hn0XCYLEVdy0z3C92Qoycq/OMEob9cVigcXm2joC
	 myfS8xFo7q9UICJi1wG85zv71ByLNIUEL3bvMLnOBIeVyEchWXHLdCliZhmMlSE/dEB3C
	 ZYhkx7V3wt3RHqm3J9CnHQ8NbG75Fx9VGizSMqgtu7oRVEnCcizrBB1whAztgpkbm6OBQ
	 tSWbVUBXUcNrzioKoYtBpttUAqB1/oz1Zgb5RaPmXW8VV0besbSRlR82WSjPryQJDBVrV
	 xy1TpYS/Poy29PveVPO6sGJOZWeTXZykRyTgXleCJ1gXnz0rEZRdkd21JbvJkrRdy3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796086478;
	bh=y167bKovLQbmOAUOhXj8UHjPCtNv55CZR1J3ktprK9Y=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ilupbt8LHRmhGW3r7UNK/ocsIu8bgX39kxLIT/lVydJ0MFOMDeaAFLerMopMRI2ov
	 EfGzhi7T94IoLR+5gnkCTK3N7PB72t0AIwLDFmBpMzW0SwC95KiubOfGfXHLUzXXnB
	 6HJHsjnAG/6cpPygJ7b77HOohfA+xy2nmqh70EkuANksYzTIJN6WCLhylv90eMNF/p
	 ir1gQAENe/t+f2G3a+MuFSAbpIsiquqOrAWDdjBQq8eu1PRXi87u8YEBh7K1ithcrK
	 ylTArAD0cfaYnLPALxqjiUr4nmAXDNjHkpz/Q4Dy2JjguSvf1wjtZCt0R1tC8c5YxU
	 Hz/P82u1EUshQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD7AE40599;
	Tue,  1 Dec 2026 00:54:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D4A9F158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C63C780E4C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vSHK_Obs-q8j for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D61D180E26
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oi/sYpNW
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com
 [IPv6:2607:f8b0:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D61D180E26
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:35 +0000 (UTC)
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-862b76e3c8cso4911044a34.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796086474; x=1796691274; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6DlW2UDsg4PTbcpPCnXCYcIBo2HJ18DVaFa7pQTeetA=;
 b=oi/sYpNW78rtDSCQLvB17yJ+inGHsE7lj8CaaYmQPzqHjcEsPgl1yl393siEj/pm4n
 2/QnIgzMmE74/hG44Tujd2H0txerVoPgtKpC6ghzddfMqNwq+EzLSTF/I3lkcpOll26F
 rt+wI11r3X/E4C/P5ZQEtq/p8sGNoZwgqJUa+LB2COWKqETPVrCjBfQe+DpIZsbalWlt
 EuwcPbxXLgwp3STKuYUe/l2naIObKWqhNPCmtOLYM0d9j74jWnca9GbZSawj8uRaI1e+
 3poGKUzm8EfBAoct7+10snupOVibt4CAspQ5taTZYTDB1HXQhq/1GTNrKnqnvFwKtLAc
 PHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086474; x=1796691274;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6DlW2UDsg4PTbcpPCnXCYcIBo2HJ18DVaFa7pQTeetA=;
 b=YI9WJV15FShz/DpFVDi6j8Q9lKhVQWxVKa4doOxP0cOgA79nzS/CnE3x9OXdxrhaTw
 5ishwLbIJIvrj+NMTv//9pnQ/PkS4WcO0m20b+ieFA+F+ZgsjxmXyKyTVSLqRIGG2t39
 DI/qbTfRDq6vG3K9+S+Ve12dD4ILnm6Ep994nMrc4dWUZ9Gy2SBVXGY5wjDCPrHoOEzF
 MHfTAPanrYIPpiydROKHJNh2qVH2LGm4hQJ2N0ngdsLQ+l/ZJkxU3zVNIY0AP435wKZJ
 n44fqsWYwR5inTwOCMErEUUBqivfB3vsuIdjlgR6+xaZisB4tRHiC2gFnMpSamrTFIcu
 iIHw==
X-Gm-Message-State: APuU4Z/jF5zsCQ6wENsVlmiXO1uiXxN854M/C6RAq3lMmrmWZjNxgojt
 KcaNDfcFmiy92FgRYdQbDum9k/s6kvV9myLBep5BnkaFEYQ8xppKe/YzyIsk4uit
X-Gm-Gg: AZFdTZe8ck/lMvMCH4+yFLlUHTUvStr1/6313GfyYm6B7sl6780le0YJpFgPSUgrzv3
 qi/TfENrPMkjT8szrCXh94mOlbGmiOVWBEVdS7fHBhFVInAu64UfFXCS4F3qIPDAw+bHBgL4K4H
 DALpIsgMcRV+HXLsLXj7liw9oxT0/OJXNcKV3angNXMlfowgCaeLA+WmnfHkbo1j6naFF8SnHN2
 c/xgUA0AKF6pSg6hOdnNys0YfIJSYbb9eUU8Lb6rJOHIrdMCinu/q3lMZA3jFOooG6VVOerKTvC
 kVmQ2aJxNE5vM6RcNj/jq4yu0zmhEUg9SHfPk+QYBe3hoXqj7uVRLu7vqEf3h16y15P9lUvrPfs
 kNIPNRhmifaPhBLBxXfTFAVFxO1qWfZbf9k/jnDN/kIlZNEaVU1MmUazkngpaGKKMGUNTGdVUqu
 9+c4koOTNk5nY09DPdEBJ7j9c7Imdy2JRk3FsZtDtJ3IIu/JLYHKvKLsMjnxaWjp1YlaolDms6F
 3iwLS67tu7s+vVnB28ustD1n+mlSKWzPHzb4vbuL/RuqcWvR3nnHEQxkB6j1tAOtOndTDfxDC1u
 qHX76A39I8Vnn1PdUk9HviPrTkHvjgzZCeHUZvDnIQ7bVECOq7O4euH9V7t1WlCT+yCreXYn0Ao
 D7dV12mUCz5UaaD+U1YgghU1yFxRH7E/15Co4dBVQI3x/K5TiOpKTwrVGdefUt3cloOO4X42Fvo
 SF2fvhySOkyoBi3KN6kllYsAWcbLkHZFUuTK0E7lt+gm1fL932uxuOGCbhIqILEXx1ptu7UASKd
 QRF
X-Received: by 2002:a05:6830:640b:b0:862:e7cf:187b with SMTP id
 46e09a7af769-8631549114cmr35594584a34.7.1796086474378; 
 Mon, 30 Nov 2026 16:54:34 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdc75sm27044360a34.8.2026.11.30.16.54.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:54:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:54:18 -0700
Message-ID: <20261201005425.1554017-6-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-uvicorn: bump to version 0.55.0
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

Add the uv-dynamic-versioning hatch plugin used to set the version
when building the wheel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-uvicorn/python-uvicorn.hash | 4 ++--
 package/python-uvicorn/python-uvicorn.mk   | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/package/python-uvicorn/python-uvicorn.hash b/package/python-uvicorn/python-uvicorn.hash
index 13232df00a..8ab2232430 100644
--- a/package/python-uvicorn/python-uvicorn.hash
+++ b/package/python-uvicorn/python-uvicorn.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/uvicorn/json
-md5  97795d0d027e3574fa8419fb4da5e11d  uvicorn-0.54.0.tar.gz
-sha256  a2e33cbfaa0306f8e6b0c13e0cb89d7d7a2da3e62b90c66e18c33d9807b28620  uvicorn-0.54.0.tar.gz
+md5  c069fe14e3a5725441838f2a57efff05  uvicorn-0.55.0.tar.gz
+sha256  b65ae5f0f30cdcbc26a104b93d7d19723aa5f46fec3915a6c247d5795449331c  uvicorn-0.55.0.tar.gz
 # Locally computed sha256 checksums
 sha256  efe1acf3e62fb99c288b0ec73e5a773b7268ef4320fe757ea994214e4b63c371  LICENSE.md
diff --git a/package/python-uvicorn/python-uvicorn.mk b/package/python-uvicorn/python-uvicorn.mk
index 8f9da07e28..0c688d92d0 100644
--- a/package/python-uvicorn/python-uvicorn.mk
+++ b/package/python-uvicorn/python-uvicorn.mk
@@ -4,13 +4,14 @@
 #
 ################################################################################
 
-PYTHON_UVICORN_VERSION = 0.54.0
+PYTHON_UVICORN_VERSION = 0.55.0
 PYTHON_UVICORN_SOURCE = uvicorn-$(PYTHON_UVICORN_VERSION).tar.gz
-PYTHON_UVICORN_SITE = https://files.pythonhosted.org/packages/da/34/30e9280707135d2cfc589dfff3cb796bd07a3aeb1a3e415ba09dd89d7bb4
+PYTHON_UVICORN_SITE = https://files.pythonhosted.org/packages/60/32/ed1b49f4eca183639f1048bc48494c8e24386c865dce1357cd108d5871ea
 PYTHON_UVICORN_SETUP_TYPE = hatch
 PYTHON_UVICORN_LICENSE = BSD-3-Clause
 PYTHON_UVICORN_LICENSE_FILES = LICENSE.md
 PYTHON_UVICORN_CPE_ID_VENDOR = encode
 PYTHON_UVICORN_CPE_ID_PRODUCT = uvicorn
+PYTHON_UVICORN_DEPENDENCIES = host-python-uv-dynamic-versioning
 
 $(eval $(python-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
