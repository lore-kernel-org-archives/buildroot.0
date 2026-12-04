Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D083606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m0CJS7El
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EE5A485E10;
	Fri,  4 Dec 2026 13:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yNfnYUNYN3xc; Fri,  4 Dec 2026 13:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F86B85ED0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389351;
	b=E/beTDfCyY4ulwwD6geo4P4oFertoeOFoxdlan3gd5P5j5CC0chrEPzIM17NEnxxEi1T
	 emlpx1DXWdBJWvsxFJ0AUtPhBi6oWyp2Hn1JLw6VBDrlqZ3b5ExMjRNvpjCxFGXBeBtlo
	 Ch7zVtQf2XZsUqlXNxlgwtddaIjTtBk3gI5n81Z91uSuRUNJR/AR54wwkBK2v2H9a+Kb3
	 AzPxRNkpuOkh3uNxxGDOMT10lB/7XwshCF4tFB+T1lJ5noSXa1dwfhlUmkvaN1pOGT6jh
	 M06U1HNMZoCxjhDM37ASnedbCEtmHJbzp/5mG8jH2+rTKHxYIe9hCND1OLdxMpBYNFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389351;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jxfCTedIFErYl3uOAr1Fs0FaTWkRkvih/wSMRGV2GdA=;
	b=rcJepvbzt2nfbr4Ib9219qvgxSYPz6R1XF/0dFxPQa+kvOdR2pou3XWNu3SMtseJCGTb
	 IVPKkouA3qV7sEBv7EwuZu7noh0Ks0LBXeX+Sn10StJj3UBy7gSCFnK/BPfhuiRLV0Qbo
	 2pzsbBCr98sF34EQmC2IXIbZGg6ZBO45vujZDj129dZdvLDOJ6+BEIs0uXaSu8v4BXSoW
	 SkY7217n4pAnR2tRSOnE3TfyD2gCuShybjBJsuOfqeRVQnhpG9owq6PYQg7vEoL+qRmxr
	 UvXUEXHI1atC1RQDSkWyEoa7InKWay2DGjwSUxOSV7vqeaiUC3/chXOCrPSCIr3oJGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389351;
	bh=jxfCTedIFErYl3uOAr1Fs0FaTWkRkvih/wSMRGV2GdA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=m0CJS7ElpWLvmTC106nGsmUZw827TYI5mIF4ledbBPLMNyAljvhlXPUcjV3JpTAq3
	 /tgH8CX4PXWEVE5wTOrCwggz7lGuhhEKYEyy3IO7YkiR002A/cPQGR9J0f8y3vgI6T
	 abtyEifOZq3bdWnGjleKq1cP7a4Pou5XCe8+DcAtQYluWYz7o4qDinHTbcLD8fyH3i
	 gUGn7jHxjMhU9Gzv78v4XFZFy0Gvhoe3qhp7lA4G1o2DkHml937bVLvEjVupKDqclC
	 0TFFspNENZMcC68EU+puKCZh5GavQZN+EqrXBPRbFcW4VK1y5piDicOny1g9YTep6f
	 1j9kc0sFFB3CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F86B85ED0;
	Fri,  4 Dec 2026 13:02:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A0DA2E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8739B85E44
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aPpla0Wxbtrj for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 46E4A85F73
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46E4A85F73
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:27 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so564813f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389346; x=1796994146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Jf2CVTP9DPCN70yvU0GdqORzalA+cqY5V9q2V4CMrjw=;
 b=jK6sHjMJu1c8Q8T7xqazmrOoKQHhgnJGXa08ovXefDVRTELpilhvUXd+meZQoOsc4g
 TLljKAk4/Tp8PqpWiwI0r4r26yNMpjTlxIRCCVEbIEzg4d1CUZGFP4hRjxr0TgCdw53X
 JSK4u67qGOISkj19W0oYr5JNxQYtcUeuPF/z34PK1hBirVe/UxKDj+HfKzta4/Qtqa11
 s+HaFQW7XHrsj8EKnGUR8/2tTdinUjToWfcsu5fCcZaSKQ3Blx+Xnfcr9M8yfcivKq6V
 oZQUK1vebPtPRQxtJL+Zbesg3TRVZNvnhC+DZRxp9TtQpeXgw0/pENJgukaQmhOLaCep
 P5fw==
X-Gm-Message-State: AB4q+uEndF31YsrA4xolNTjyqr3roJcS0YeCWa1VS3iYLgcZ6Avu0ByV
 //TQCf9R6l6FW6awOGUr1ND8rJxX1fRSek0zqHoOuDZxPCKdw4LBEzLkZm3UugNnjlZzoFDXPTW
 AXaqDIMY=
X-Gm-Gg: AZFdTZdZD0loSeYXrUfM5/5MHEf8xKzJ9lKiQnwlQY6FRNPUVktwUkogD3CaaF+T0fQ
 TUEofA84lcznEF6a7+97C2m9g5o/WOlhhe6nLklHEoz2WyAI7uRIv16P/0wwi8a5dVGwvc2aCRc
 MFZalQfbebO3R3BAEdG44AgM9CGkCugdx8vd4nfGoXGxbJoWaNH0uvoB2qfslxiM2150DI/axv4
 IZeZWFeuUj9zSUUx1B9aK2LRZgoxMpG3D98YIDd+OGr6bRItE0l6PKFNnchaHbOiuZ0u1wpXBL6
 z7Aa2VaFruFVlc94kT9SNgFqmAFRtgsIEbxfBzQOamVfur6CwLkwYssijsf1r1ryv7Jxp2bgnP9
 QyJAkT/ZAjmutZnMCz2Fhej0VcoStQXGBDeyCP9uZdgXQSkIEQOFJkna2yruDLFg2k9PO/wTP6i
 ruA9nm4Hwb+AgZMZZp9WUVXTZHEUx7xCt89alImyj1MsOBCqpIZPsvQ+PGo8huSLDs+N7GQEdUg
 ZTFxoSqa5Q1fkx8ab3XOm33HL5oXpcRydxC8W7NkPgGtLzKLQLfgCNtfQpGo5YghjskWSeyRXTR
 ooS1a1ZI7EDnMJyQurBkcTdC6kcnTj0=
X-Received: by 2002:a05:6000:186f:b0:4aa:76ce:4b9f with SMTP id
 ffacd0b85a97d-4d1ed1b71f2mr4700145f8f.56.1796389345721; 
 Fri, 04 Dec 2026 05:02:25 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0c9sm5175587f8f.28.2026.12.04.05.02.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:25 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:22 +0100
Message-ID: <20261204130224.1525760-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123174624.1851887-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/2] package/swupdate: security bump to
 version 2026.05.2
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
> Fixes the following security issues:
> 
> - GHSA-68fx-rv4m-vh4r: CMS / PKCS#7 signer name check
>   (forced-signer-name): a crafted signature could cause a double free
>   before the signature was verified
>   https://github.com/sbabic/swupdate/security/advisories/GHSA-68fx-rv4m-vh4r
> 
> - GHSA-9r86-v62q-p96r: CMS / PKCS#7 signer name check
>   (forced-signer-name): the check could be bypassed by a signer whose
>   certificate chains to the device keyring, adding a certificate or a
>   second signer with the expected name
>   https://github.com/sbabic/swupdate/security/advisories/GHSA-9r86-v62q-p96r
> 
> - GHSA-p837-xh6v-hmff: GPG backend with gpgme-protocol = "cms": a
>   signature from any certificate, also a self-signed one, was accepted.
>   The root CA must now be listed in trustlist.txt
>   https://github.com/sbabic/swupdate/security/advisories/GHSA-p837-xh6v-hmff
> 
> For release note, see:
> https://github.com/sbabic/swupdate/releases/tag/2026.05.2
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.08.x. Thanks

> ---
>  package/swupdate/swupdate.hash | 2 +-
>  package/swupdate/swupdate.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/swupdate/swupdate.hash b/package/swupdate/swupdate.hash
> index 6a32b38c95..d10cb43409 100644
> --- a/package/swupdate/swupdate.hash
> +++ b/package/swupdate/swupdate.hash
> @@ -1,5 +1,5 @@
>  # Locally calculated
> -sha256  26236a354e8cf21806d20a76728b3805ae49c23cfb2eb794fe91d1f0b280298e  swupdate-2026.05.1.tar.gz
> +sha256  48ee7b4c8a8258c4b4c4c9284c40d3e79c49ef52a4553a69b1a1f6f41207e392  swupdate-2026.05.2.tar.gz
>  sha256  4cf04ed34ff0ebbf5c71345b56e6af5093fc17206364cca0ebbae92ef3940683  LICENSES/BSD-1-Clause.txt
>  sha256  e27a3e87706b3aa5ff2e50eaafe2e6ed5397fbf2d7679eaf444a6d000518a3a6  LICENSES/BSD-3-Clause.txt
>  sha256  0558101984550fa84d1d13c2af11d116c20079d2be58711e8d99cadce7009192  LICENSES/CC0-1.0.txt
> diff --git a/package/swupdate/swupdate.mk b/package/swupdate/swupdate.mk
> index 2384dea33a..9d68c3b72c 100644
> --- a/package/swupdate/swupdate.mk
> +++ b/package/swupdate/swupdate.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -SWUPDATE_VERSION = 2026.05.1
> +SWUPDATE_VERSION = 2026.05.2
>  SWUPDATE_SITE = $(call github,sbabic,swupdate,$(SWUPDATE_VERSION))
>  SWUPDATE_LICENSE = GPL-2.0, GPL-2.0+, LGPL-2.1+, MIT, ISC, BSD-1-Clause, BSD-3-Clause, CC0-1.0, CC-BY-SA-4.0, OFL-1.1
>  SWUPDATE_LICENSE_FILES = LICENSES/BSD-1-Clause.txt \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
