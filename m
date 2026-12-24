Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BD9606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZrbEo0gM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C516A40D89;
	Thu, 24 Dec 2026 10:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqwikHhYTGX2; Thu, 24 Dec 2026 10:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9D4EE40CAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109955;
	b=s+R5WeVUSSSNWhXTXwjtOzUvIrnQKvv67zHquPcDLCAfTKR3b9YXIhCzN87TzP0Pqgyf
	 dKefFSs4hmkk/BCXJmPdWRGivXl0f9aUxFKwjpp8p5O+NhIfPRyGY4U2nIfv/zpPI1Xpb
	 ko+JvMqXz1vobGzMLpueKlDAkV5aSVMRPMb8lOxRREHN6HSA99nXjvNrm8lq9CWxpDTLm
	 Aye/U7MOmEhPqM90QJk2YleSfu9hjXK6w9jGsQyJXH3H2j8m1LVTw8OeZ9uZyw0VUyHRm
	 cgsbMYtlVhcixuqhbOVpisM1oD63MbhjZNrzE+v5advdRbz5HEFTCYq5kBZdrf4Xnaw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Cc:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hYZETWz8Gfq37hy5lWpHt+SS7p4+mZGY6cV0XjSyxyc=;
	b=l5zRuRVd1kT2FMLowV2qfTDjkvoLr4cLETLSPBYHMlqKO5taVg4c0vzGJ7hvdr+3KdD1
	 NZyf8alkbuSxT7vNjT+I8OPjVuYEEFE3/PhjklIimDwI9d619HicumjjiOHxXNtc64gF/
	 WnzuD1BYvDk5XMu2+Y28b875kg/H5TpgVKydP+E7/cAv0gzcr/+vNa/j2JyWfb3G/4u33
	 ZBKnfo35wdlmNNwu2oGjs8BnUorMIHZK4SaYpyrgm+1XVNfPeyteZ0XHULzxElUi6gcPr
	 oIaWCUlzbNslim500U2U4KafwPYm6YDP0hiVZ5YC6Vu+sdxqW0nuTtkIb0MFWAics5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109955;
	bh=hYZETWz8Gfq37hy5lWpHt+SS7p4+mZGY6cV0XjSyxyc=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZrbEo0gML3DGn41xYF7r3OrfjWkrVbNSbGKsoxCubE+V1H/PJDHLqNT0n/+4TaZzs
	 5oQJwR6JygcjjDwbqSlQifmFenHfO8ckPPSUUWWyD15zsZFY3yjYaZu9eNaJIFkd7X
	 sWZCT+JT9ZJymMq+DBgW/+auR+4QE86FMXlTaC/rS5HkgF+xdQwYznwKC0N3EA9q9q
	 Orfkc6v1fbudICp2/9Uh5+pWbmNo32U2uy4PbYkKlRi2QVAQgqR2cdz7dhjUS3xWcZ
	 hhcalJjEOREiFahhzDPSnRghtkeAN93ht/uezM82SQjNDgZQuMbXm4CD0XWedMWIKI
	 /nOrgiSz8JG5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D4EE40CAA;
	Thu, 24 Dec 2026 10:59:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 23579330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 11CB681213
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hBVsfUuPFKL1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C99ED81201
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C99ED81201
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 10:59:11 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4efb90d8790so1769730f8f.0
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 02:59:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109950; x=1798714750;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+qKtzs0/cgzJ+LFCb59QZi/pPP+QavcaGglBWQSyOKE=;
 b=piiY9xj3nRlUCNjI2jsH3JTonwEGK7Z3cZP2PQ2hxBaUdAkzobN9OMA8iy+rCEC3dv
 FuWN4eBduCI8WB7Q8rK+7Nxu4j4s2haH7xAy3N8xx+ofLcxpGJexFRB3XYvK/8ywVR69
 bwSQqoqskjBXyv3dTiPPSFQhBi1SenkV7OOfYZcldecD7LuJrARlbNqVPi4BlMtfWdy2
 b2n0nrDg+fzewRB2Pf3334JMacOhpv7EStOpS+dT3s/CFL+WaRFuRHviYS3FVSTtJEBY
 oFfJJ/C9Cl2pq4ecOUpma6suB9j1SuhYq89bFkVEaLwvBaow66I+nCGnVP//97YnqpBW
 v6uw==
X-Forwarded-Encrypted: i=1;
 AL+hErEpOilwST2VtK8PeV+Pvhojhs1TYi7FyIaLndOlzRgAeNMdHSr/Tp3kiNwOYBpeA9CwRIpsXGFMg8o=@busybox.net
X-Gm-Message-State: AB4q+uFUfGya6NZtWIzPXSo3M8E445QfWrlPddylMaa7GP8w+gjd3HDK
 2hL5/VEpJEg73GTE92APOqMEdzvYPuVgaBLj3wDrFF5PR0jX1aiMYk/kPSCyBH7JY30=
X-Gm-Gg: AZFdTZdoWlgSRnlz91ZihVFU2GzgpPWkYLwPG3NyFYU52b2PXI4qVpwmqEKoUWmtnRW
 5vquh2qJbpSwoOJLaCUkSzGwdPwBdOhg+Z2gTqxhVU8pyfnjpTakdrWoXw2ogjg+Kkk6GensSzK
 NKCIRCC90QvWmb4O5006d78BkYsEp8Tp1ncYH1Jwqy5Y2w9b/QOfpAXibugeRdsnh+U4vTp93ov
 wTU1UugplusLbt6QACv2KL7lb2pJZGrA/77rtSwrctkXC4PxeNg0etHWoMEd12giyB8ktcSSpun
 ryFDAoQ5yLjkS+SQ+AV88QcaswhgzcGwecWD0wJXPchIo0GTYCCF2oSy1ImZ9gj21gPMO3lOwvA
 0/EA1/hSWGGGdqJjbWvKLeIwZREbOdEEMLr6BpNHlFikaLhQIP2PqwP1jo1Z4yWr4CkDgTjsn5X
 CnnjluGtSrZ4pUE6Y0o69AIYw9DA6z6m9H/Tpbrn9gZgcDMuN4tYq0SNhU4Nh7SOq9sVcxANghm
 mvdQxxdnMwdo/rvMJp8h56rCzVP3p5BJsKaPuIzbbHfN/5d5jEaFJI8FLm/VmM3RuMkG/eVxKgG
 xfzctIUuf/66L29qWsiW4spjBym3pPXWbTAubFRbj63cNVLgegk0toBTZenbKwkuIkpsOx6x1w=
 =
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bdcf8bfb23mr157579535e9.13.1798109949720; 
 Thu, 24 Dec 2026 02:59:09 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm296821295e9.5.2026.12.24.02.59.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:59:09 -0800 (PST)
To: buildroot@buildroot.org,
	Francois Perrad <francois.perrad.86@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>,
 buildroot@busybox.net
Date: Thu, 24 Dec 2026 11:59:07 +0100
Message-ID: <20261224105908.689840-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221091657.179589-9-francois.perrad.86@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 8/8] package/hare: fix build with
 per-package directories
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> the generated config refers toolchain into per-package/host-hare/host/bin,
> packages using the hare infrastructure, call this toolchain.
> so, add it as dependency.
> 
> see failure on https://autobuild.buildroot.org/results/e69/e693a6d01e1f473d4b0462d2bb99e498f2d66cc2/build-end.log
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Applied to 2026.11.x. Thanks

> ---
>  package/hare/hare.mk | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/package/hare/hare.mk b/package/hare/hare.mk
> index 9246e6bfe..686acc4fe 100644
> --- a/package/hare/hare.mk
> +++ b/package/hare/hare.mk
> @@ -10,7 +10,7 @@ HARE_SOURCE = $(HARE_VERSION).tar.gz
>  HARE_LICENSE = MPL-2.0
>  HARE_LICENSE_FILES = COPYING
>  
> -HOST_HARE_DEPENDENCIES = host-harec host-qbe host-scdoc
> +HOST_HARE_DEPENDENCIES = host-harec host-qbe host-scdoc toolchain
>  
>  ifeq ($(BR2_aarch64),y)
>  HOST_HARE_TARGET_ARCH = AARCH64
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
