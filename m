Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85830606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E/aa7YIP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6208F40E7E;
	Fri,  4 Dec 2026 13:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VBYl8WaMpgjR; Fri,  4 Dec 2026 13:03:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E9EF40E80
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389383;
	b=CfQZN9n13Q9vXnZUIFK1+qFj8EMLmPxwS1z5fsHjz423FxnhmUk9udiXtZLfadLdb8OG
	 C9gDEng5WLfXbkNJq81PDQUwfrEGDxlht2+IDDcoy5fPh+vtHMwEOGOjGAnt0QYCoKPCq
	 Fdzs+J2i3bxbsAdtyLN6HDYrLrE3z1FPOn947J6bkYo3htIY8QCCcGVyHdhEZeRe4ikba
	 G0O17kqlxCYFeiaV+jCnig574Ar4bJK4szzwLTUyOm99iqG9PiUb0a4G9uZvnSzzrei4w
	 AfnN0INAkXR+Q/tsSY1CHmmS8ptWC03kMJ49SAiR5p2/t1My0u3A9GUmvRf3uQLtL2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=OPHxwKn16VpoOqiu5CjmxuUdxX0TJM5+JKgZYq2lbfs=;
	b=LVysyho14b0ztdncj4Fh+GaMopcWQfrLUXA104ehDfUNLPOD8CEHoe3Y3roxqdq/G1TW
	 NasyYkLFmUMJaval0iq+n3wo3byHiFP2HhvMIsctOD5cBcBLS83pFK+ysxxvsTIBFPg2Z
	 ni7hp+nZ7fFKcENvEIOnsXMBAH9GYxEha3g0IbgZNKBH6xMR5bujblbCpHgDm1SzACKI3
	 zflWgXDx/jTSKjVaFG/lzC6xXmmaMkUJhJ7uFJ/SnBZDY8gQ4ddzga6DThk1zAFctYq6f
	 x+fekrIwnyRitB4NeD/9PpAygVwWhXqfIzxexr2a4pp1Pto/rG/JuvIVlgA1bnNFxUg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389383;
	bh=OPHxwKn16VpoOqiu5CjmxuUdxX0TJM5+JKgZYq2lbfs=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=E/aa7YIPFml/5bmYTmikVDoi05hka9MqbIILSm4+qJr7aFT29Rzrtw03N98jbVU9L
	 ZbhBAG5eOGeiLfgdLBNPlA8wKsbKDw4RKuSUSfmPJ3O8h43zhEkHKiikncNhomx8Gf
	 0md0eRWbgUbH5U87r5d9e9+PD5CK1sVshfpsj4yUU4vLdXt/BavzGEKGYnKKIwETUW
	 nyvk9PA/ZjheLXfDVgCftQRjh6bXkuWHq570I1YXkIc58uulEUyRL76NRSzTz5jCNC
	 e+SKlJ+0SyB7hlIG4fQRvG3eSJHjpGRwnmNexh97Fvrf9L2n3WTddQCGwLtyfu8YGz
	 QKwIDhoShb+yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E9EF40E80;
	Fri,  4 Dec 2026 13:03:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B051B9D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A138285E49
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SdfWfkIqTILR for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9884F84232
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9884F84232
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:00 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso5314325e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389378; x=1796994178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8m7fhyPgcaERnS8pdcjPXbsnlkyGt26oe1jOzgX9nfw=;
 b=kw+IocRgiEwsGa7TOETLJACDjulnB4CxWiDfZ6MZSofKLHUuC+nCUjsIn2kYPjLM9d
 EDwbrGYVx3eJoUqPSwNUysyIiWPFi6fVpqT6tAJGc683Pi1nQTNTDv7165H23RHpBw4u
 mnhUMfH70gNLCfFrSPzZKPf01QEWLQHtwK1peXnFpJpTLazrJbM/KIxVfPhfy341etFZ
 Vr2Q9BBqw9QRYvlsQdYRzL0B82Ks8rTrWnpvzbWjbz1zuVo+gaZa3QaTakfVwRbpJ6V9
 WT+7lDbwe8vx/RSS6LhIPLFdCjcQUlF02stdiDC/OfIgnXvyVPxIenVZ7ZTjOSgXNmKG
 PKPw==
X-Gm-Message-State: APuU4Z/eRv5S7bt5I0Rq87iJ+4beOA+NOIpEnZT/FS62nvQ84O0rqPTQ
 nTohj3yC8gUJA4gP6nhb2ubWXidNVFJonqdTpmJdzdVkvePWVbhuPia87YVPbm/YVF93Ou4nfFX
 fnNehEOU=
X-Gm-Gg: AZFdTZeBJt01O5kSPyqdQaMG0IQihp2SzSUy3g1dubpPw2vgmx2EQEQlOQpxtV8dSt7
 SP/5jSKORrO3gg/85A4ZYuz33STq9SEHUU1VtuWH2Ws8FCNp4EULc1ujESkeJTNYMBIyOKbhheU
 SAjprbmPllSRotHSCcDMSJiqBoR78vfiGRB4ln1e1AyRdICLYNs8fghCKOI/nREeISGTUkDnv0D
 9R/PoLyYixnEBvyxce/JivAe+cWofeYGrdoJ1F9SXVI067j6YbpfzHGCZ8Qtzm3CpcT8DW29chG
 gfGCRK2Wdfo4ip5coUxsjisxpuTMt2kKe8tgNCNn+jLsAEMpEgqBbQ5+v5lkNDG7R4zV3tpm+us
 IyJM41/mWD1vAsbYcpPwmzLrU3m8Ai/LAMrFo4AFOagNNnkp1KmpioYI6F5OZ3X0uq9yLrsX46q
 4RLbkMbiMJyeGvR0u2n/kPNuZu/syDYwSFlHIba1A1KqTU/LUfLaUCH4Uh9qaK0r2wPgeck8aYT
 GbAHt+hDC+SY++Q6oStua6xa87CHyXvdCTkDiiK1oqIEs6FLsfvBmDuTkjw+UxcRX1UNNh277ui
 Lqp2xJRN8sWN6/QsZCTEgg6i7L+s+L8=
X-Received: by 2002:a05:600c:3ac5:b0:4bb:647d:dabe with SMTP id
 5b1f17b1804b1-4bbeb6fc0e2mr36802005e9.3.1796389378397; 
 Fri, 04 Dec 2026 05:02:58 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm165173095e9.6.2026.12.04.05.02.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:57 -0800 (PST)
To: buildroot@buildroot.org,
	Frank Vanbever <fvb@funkworks.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:55 +0100
Message-ID: <20261204130256.1526088-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124103554.696850-2-fvb@funkworks.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/2] package/libmodsecurity: security bump
 version to 3.0.17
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
> https://github.com/owasp-modsecurity/ModSecurity/blob/v3.0.17/CHANGES
> 
> Fixes the following security issues:
> 
> - CVE-2026-61812: HTML decoder missing entities, leading to evasion
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-cxqf-vgrr-xxrv
> 
> - CVE-2026-61813: Incorrect libcurl TLS hostname verification setting
>   in HttpsClient::download
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-2vqc-36qp-ccmw
> 
> - CVE-2026-73856: Response body inspection bypass
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-vmg8-j66p-vgvw
> 
> - CVE-2026-73857: XML request body processor uninitialized pointer
>   dereference
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-jx3r-phvx-2jmj
> 
> - CVE-2026-103932: PCRE2 @rxGlobal match-limit errors are converted to
>   no-match
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-5m93-4h75-3p2w
> 
> - CVE-2026-104259: removeComments transformation fails to strip
>   adjacent comments
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-qrch-pjfr-9g47
> 
> - CVE-2026-104269: RFC 2231 filename* parameter bypasses multipart
>   filename rules
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-5pww-8rfg-9crf
> 
> - GHSA-4j47-8qcr-jf59: t:base64DecodeExt discards the decoded value on
>   malformed base64 padding (no CVE assigned)
>   https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-4j47-8qcr-jf59
> 
> Signed-off-by: Frank Vanbever <fvb@funkworks.be>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/libmodsecurity/libmodsecurity.hash | 4 ++--
>  package/libmodsecurity/libmodsecurity.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/libmodsecurity/libmodsecurity.hash b/package/libmodsecurity/libmodsecurity.hash
> index 011059d91d..25ef142383 100644
> --- a/package/libmodsecurity/libmodsecurity.hash
> +++ b/package/libmodsecurity/libmodsecurity.hash
> @@ -1,5 +1,5 @@
> -# From https://github.com/owasp-modsecurity/ModSecurity/releases/download/v3.0.16/modsecurity-v3.0.16.tar.gz.sha256
> -sha256  739be3c71b1939f14e91afe1eeae654acbd440da11bd29790458840bc315b4c0  modsecurity-v3.0.16.tar.gz
> +# From https://github.com/owasp-modsecurity/ModSecurity/releases/download/v3.0.17/modsecurity-v3.0.17.tar.gz.sha256
> +sha256  f283b33d5c21130fd3a15c84a93a1abe12bd1949edaf44288b12af571b671a50  modsecurity-v3.0.17.tar.gz
>  
>  # Locally calculated
>  sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
> diff --git a/package/libmodsecurity/libmodsecurity.mk b/package/libmodsecurity/libmodsecurity.mk
> index 653b4fd159..05f6d95f22 100644
> --- a/package/libmodsecurity/libmodsecurity.mk
> +++ b/package/libmodsecurity/libmodsecurity.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -LIBMODSECURITY_VERSION = 3.0.16
> +LIBMODSECURITY_VERSION = 3.0.17
>  LIBMODSECURITY_SOURCE = modsecurity-v$(LIBMODSECURITY_VERSION).tar.gz
>  LIBMODSECURITY_SITE = https://github.com/owasp-modsecurity/ModSecurity/releases/download/v$(LIBMODSECURITY_VERSION)
>  LIBMODSECURITY_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
