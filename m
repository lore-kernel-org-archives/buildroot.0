Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5DD606A68A
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cZXAQmsJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56A4540E80;
	Fri,  4 Dec 2026 13:02:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xpEIwwWita7D; Fri,  4 Dec 2026 13:02:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B21440E7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389325;
	b=k3/PrYSlSXoI3La2sbo2MVp45MRJuNuDUHQLLD6zRNRJMVAIbGq+XIpb/lBGGh0nfaP+
	 56bZ+Eb7Lumw8WwDHB4r/8i42SkwHMoA0zdLcaFLh8Q/s4a5Nm51698/atb2HyWdibAAR
	 ddkfIsGG94nQ2XpidWv8xs3mbCYU4sLBV00lMVfLlY+nE0iMHEoeIlM7AdBDed1zi5ihT
	 TEKFFXZxQpdQ6hgDCtCCDO1wOcr0L8MnCWS7qsxKQdRuP0mfqmd+nTMW+/gIJZBEa7sAu
	 oIcoEs+TVd+Ncwc2PdG62m00LEagZpjrAlD9uGCUaWBrI3uhmYHrSV826iiv5oucYAg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389325;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Z9AB8oj6+b+b43Hto1l0jG80CPq7dMWP1A2o2DsXIhk=;
	b=R2aOjKE3n90VvsJurpAjWcCsM3AQFqO0V80E5Whb5X662tOx6MJ4keHSQH7vBqoaiShs
	 qxr+u34fwRi4pEIlxnB1fuuXECO0CXmEQca0FsXIq5GBcDjlbmUX7Qnz+GBKqHFzWBxyI
	 sv4Om2/g+tJ1rVSKJnxrjYMSe9DznKZqzsfxAqY1domelUA6V2eLXBecFQQoYQqYEx3IB
	 eonlpXub0q8ghqemfMwoHhspVvQSo6zlMC6O4PW6WaW/JVfmXLkPag8tuQ7wEXBz/427v
	 hkz5v7/shybXPlIn+wQuSefptjKAI3eOd0MLcj5jfprsTSc2YYjLIpZVXhWkmmn+jiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389325;
	bh=Z9AB8oj6+b+b43Hto1l0jG80CPq7dMWP1A2o2DsXIhk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cZXAQmsJztG9bxP9RX9RZdDKw2GYtRpZqUkn9uwae9GgFNdRh+8PcUK8cr9Vlr7cX
	 HFYSIxYLcWOMAxqxSzv/QfIhRSBrHuYJE87YcNXKnCezmWlBgpssm5GJMP7eI4clGj
	 DnVt33Op/No8TcwHBqxmxwX1QkqCW2A1vocM6HTGs8tihuH+8+uIkAvoe11HRiYIZV
	 75aebxPX5qnmH3a2/0BXqrQu3+NJSfbzrJ9jaJZSbCLR8MS2GLcJBNgeQg3Y2rPYAw
	 sHWSa6+oL8+qEjT9bFEaVAGHEbBNLnfBgvHjZBoLwqPH5FuqtxvMLfB2MeoSGkCBzo
	 l4YKRG3QEghYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B21440E7C;
	Fri,  4 Dec 2026 13:02:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 92A72E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 78A21400A7
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mIutSQOmHe3e for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 14D2640048
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 14D2640048
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:00 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c5118deebcfso157575566b.1
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389319; x=1796994119;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ln8Ajf00uaC1DJfAOfQmmKGSUQs+7UtDlcW5xRRm2F0=;
 b=DEDQAzpZHbGKXeMDg2MOGZTSHBOJLbk3bICsP5kuejVNj+drc82PR9B/fuPCpLQGbb
 kz3me8SiShANnRW2tKaDcsAiEQMC6L4bsBZ3TugfBoSkwiWZssKboOOwpzpbNOZsUks4
 uqpvklXpu99bwFaCN7tFaF7s0KV1wCfwD6WliOa/593sq0Y+B4zgok+LkxRU/cwG5y5t
 d4qMB1gzHpgOwoNFuVmAEqzK00NYluWcyPm74fzld+5qyx5DUQzlryLqZwdzfdI7/2je
 IW9yOaSMmuhmtlDSt1qNllDQ+HKp61jZ5VrlfhSygl2TCqcK3VknY866FyawZ00FoeDs
 aI1Q==
X-Gm-Message-State: APuU4Z/SamvlHTwq5yFz3yaE0NKqVUofshJjcTGSV68xDYK1LHNZhNI/
 AV9XsHuIiFj3OpAmxqdjnQdACi7bTV0QSjL6gJnS3Cfiari9GzgT5Z8Avq8x3BNSVA7eHW6wUqx
 IXxmLrHU=
X-Gm-Gg: AZFdTZcXkH+JTQrvKusropMetzIV3rF+usTUISCpRp4ifXHbUkaUprMOK/HDHLzT1Wf
 uHu7gprpdU2P2/HPPSAUL/yubTMlzTA8mMkXymPMnq+yLCSa0qlOQKtLMBPErtxNja2RLjh9QIq
 4aAEZfyDDMmBuw/d45/0Bd05qX4jOJAXzvk+Qk2+A5MBlwpXbuhGp234EX+jHOXwyq9m3TtSPsS
 oiOB+Vcfr2mb7q64eYc5EYhSbDL7L/iblH49lBpY3m9Ky3ALCcRW8rIThpvQGl6YeXpV5pbMCtS
 s8P2Mg0u3YmTPQmh4XlFw1IlB0urXC8VDRO822xk81nsn2gSPD+cPg7ZpD8GnTwhclT1CFGFgrZ
 mTDSb3Zwe+h3NrPqIF88Jkpwv4sBcCNtP7gNYYsYECHscvWCCMWO362j/2czlfWmq7qqmYfmzoB
 bS7tiIieqn6hfBtnn0+Bu3giAqnk3ohdk/daeNSuHYZJtXEDMsxx1K0YU7vrZGgNVchLFZjKHKR
 vOLUBMCS1e14BylZzBxtqBi/3BzXkX/MfvSPxKR6ckpXpRRIpVbkT5yWGNadRSTLNbEyaZ5lA8m
 qW6wdQqB+nXKlHI91OHoZDGtIWCZV/g=
X-Received: by 2002:a17:906:c3d2:b0:c52:6fa0:5f1d with SMTP id
 a640c23a62f3a-c526fa060d1mr61436666b.35.1796389318655; 
 Fri, 04 Dec 2026 05:01:58 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e021sm4971390f8f.50.2026.12.04.05.01.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:01:58 -0800 (PST)
To: buildroot@buildroot.org,
	yann.morin@orange.com
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:01:49 +0100
Message-ID: <20261204130152.1525368-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <073f42e897525c61a26ac756cf05a3ed5e1d83d9.1795426541.git.yann.morin@orange.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/4] package/distribution-registry: security
 bump to version 3.1.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Fixes CVE-2026-85747 and CVE-2026-46595.
> 
> Signed-off-by: Yann E. MORIN <yann.morin@orange.com>

Applied to 2026.08.x. Thanks

> ---
>  package/distribution-registry/distribution-registry.hash | 2 +-
>  package/distribution-registry/distribution-registry.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/distribution-registry/distribution-registry.hash b/package/distribution-registry/distribution-registry.hash
> index 9c2fa922ee..3ef8dac11c 100644
> --- a/package/distribution-registry/distribution-registry.hash
> +++ b/package/distribution-registry/distribution-registry.hash
> @@ -1,3 +1,3 @@
>  # Locally computed
> -sha256  5ed3891ed90c7d097304f49aec2e1f16299770309e2f424b5ee9531b1da2429a  distribution-registry-v3.1.1-git4-go2.tar.gz
> +sha256  593cb55ca7495b35620447fbec5cdb1748f2ddd2fc5763fa64d3fe8bb09bd974  distribution-registry-v3.1.2-git4-go2.tar.gz
>  sha256  cb5e8e7e5f4a3988e1063c142c60dc2df75605f4c46515e776e3aca6df976e14  LICENSE
> diff --git a/package/distribution-registry/distribution-registry.mk b/package/distribution-registry/distribution-registry.mk
> index 1119132b48..ed44c3c206 100644
> --- a/package/distribution-registry/distribution-registry.mk
> +++ b/package/distribution-registry/distribution-registry.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -DISTRIBUTION_REGISTRY_VERSION = v3.1.1
> +DISTRIBUTION_REGISTRY_VERSION = v3.1.2
>  DISTRIBUTION_REGISTRY_SITE = https://github.com/distribution/distribution
>  DISTRIBUTION_REGISTRY_SITE_METHOD = git
>  
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
