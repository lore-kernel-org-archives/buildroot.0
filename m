Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51AD606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lsiZdnJM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=giO7A/zZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92C3081F9A;
	Thu, 10 Dec 2026 14:19:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qxpqiBW4sTlx; Thu, 10 Dec 2026 14:19:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 74FF481EF2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912352;
	b=akNptij8IG3Mr4NtQoGkFEAkb9VWq7m7VEJrvg8UYi7MkpUv+fqs9POEaBsigCeJGFvS
	 Av/zPkXL/iE/aNzRZAz4LpkyQ+OwBXhekWDoQn5EKvguYSgWYf/pYwCHMvPrhTJdNm/lb
	 U8lsmPRkeqg3XQ+uFK2gnMeu00YkD7+cuJbyS2rspNezOpv4mcxBqZb4vrS7mu8fq6ndM
	 hm9wAi/vMoWu164e68O1PrhAD+rTsvu9eW4eJ7Etd8MIF2TWDpBWx3Zguluoj9I4ADxDD
	 2jGUp3tkntAQkmO7gaMDfNkYGRnX54XDieAQ3+NSRS2i/ZSHXzAbMeRbcXT5+RF4Xhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=owsB4+0llo1J/kLlXqwL4GkCdl46iPKymOnhdSXSfZM=;
	b=N4xCQpb6pwFzwhWd6lJbO5SMXxoZ4pCd2dDixTgIRiWB7b4Mm3aaaKl+Fo/HJEixvKoh
	 /DKAMjVEWLbjzXwSTXxYRfH65nRTlNk3uhjAENl5kG2CYGdAfGVucEbaBEWbAwfoNyTWg
	 o7hAQzdUaWYp23nbFLBqk53TFdw9VTtAEigbzpMe5vTiezSjXpExcrSPBH7qu/YsLGhfU
	 BuKUkX9FF+NuGEk6VZ4oRIGYeiMexrRV2+BdsvXPizdLUL1ClVMhV4ho9hAnpeYz3Ge/k
	 qXpzB21o0rytM22KNW+XhYIaWFtBWU7QGcE68dithEMgYBULi8XWijlBV7aj/GAvm0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796912352;
	bh=owsB4+0llo1J/kLlXqwL4GkCdl46iPKymOnhdSXSfZM=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lsiZdnJMuXDpkuXIZ8YiX0N8Y0E9Dyj9fVf2yf8D59kceHYtYdl2r91hCrK206Puj
	 VZo0rpTecc29U2s9cz+qvWcGIV/4kSN0eACMOhSS8vui1X33JAaOAZG/Y72iudnFd+
	 puFiZ3hH1T+FtRwLjvOZTtQt1H4DfL3+YBuZCVrXgrTXZ/X6O+py1EEMBTpeTNNtCX
	 D4+Tojit09BsDSibETxpmratYSn4ZcBq2IDuhVugsgc8MVI4WLcuRVkx7neLyaRBVy
	 Nl8bchuNStAGYdC+m0TTm6G88+EvyokwpksKeZ6iWLv+wP2PrD+TiwqTmSdOw2jFQI
	 td5aND5w84Z5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 74FF481EF2;
	Thu, 10 Dec 2026 14:19:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B9533478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:19:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9FAD7400FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:19:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jF3J1YLUXEKo for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:19:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E1FBE40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=giO7A/zZ
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E1FBE40071
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:19:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bezBxcwCM6VShbezBxXBqF; Thu, 10 Dec 2026 15:19:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796912345; bh=4rCjScdjPLZJoPNe4a63YDbIeiY6ibhtHOSsavJPfTw=;
 h=From:To:Subject:Date:MIME-Version;
 b=giO7A/zZGxjw6VL0gofrFY+BAhEmlv/H+R6nKzHMVSPINEmoMNJWmoGWu2dfr+JNK
 LFXH7wV3MHzgY/EtoNBQG+EQsYBEtYQGUEnrfMB5jM4mqJOt6KBR8Hin24L/Hh8PzN
 49Hoatv7mfiv9MRKiPXy4Vcz5Hk5f8FPV35CarslgDSfqt7rRKLCgpTMtYOwdp/AJJ
 696d/KQIEBPoKtDZIhMYvhmsdpMN3gkr6Bt1KCPEYRgCqhIWvraZhe9IapNMh5vPgH
 Ld0CM1dqAmGpXPsr2UxZstXK4CBi6R5OZATKAR0xdgXHN3obPmUk1xNOc5YGx32veL
 xaOXb5YFOqMFQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:19:05 +0100
Message-ID: <20261210141905.1426022-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210095523.3141733-1-yegorslists@googlemail.com>
References: <20261209214247.3306219-1-giulio.benetti@benettiengineering.com>
 <20261210095523.3141733-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ9wc2WMsQ5Mqmk8LTeYq0hs28ldV5sDciTBDZRLkJuWfP4JNjugvvcjFu3hN2NC3fBQXLu31breJkebb8C7A0sT2EsA6hKBqb8ezkBXNGZ/f1mLZ1Dy
 c+5zAbZDr2s6eA00m28SfdRNtb3L4U6e0EpvmzpTAyKII1OzqB+fk420VafXzYr8ln8ZOykyx1sUvv8A82tgDafLDr0f8fYwTm2jxm6Lpt/6UkuBDRsAIUZb
 esZ604TxgfhhUUOQwYrf896y1TdBdM+i4RnYwFTRglcyQH/rthZj/eJuPhhoO23i3o5riEn9UmbA0bjmyIPO5Q==
Subject: Re: [Buildroot] [PATCH] package/acl: fix build with musl and kernel
 headers < 6.13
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

On 10/12/26 10:55, Yegor Yefremov wrote:
> Thanks, I reproduced the failure on bootlin-x86-64-musl (headers 5.10)
> and the patch fixes it.

Thank you for testing it.

> Could you add the origin for the LTS maintainers? libmisc/xattrat.c
> first appeared in acl 2.4.0, so this has been present since commit
> d1111db6fc1b ("package/acl: security bump version to 2.4.0"), affecting
> 2026.08 and later; 2026.02.x/2026.05.x still have 2.3.2. So:
>
> Fixes: d1111db6fc1b96579d799acba3edc177de9dc7a9 ("package/acl: security bump version to 2.4.0")

Done in V2, together with your Tested-by.

> Also, the Upstream: tag could point to the archive:
> https://lists.nongnu.org/archive/html/acl-devel/2026-12/msg00000.html

Done in V2 too.

> FWIW, package/attr got the same fix in ff13903bb4; it uses
> __attribute__((aligned(8))) on value and a (uintptr_t) cast. That
> doesn't change the layout here, but keeping the two patches identical
> might help upstream.

Good point. For the moment I've kept the patch identical to what I sent
to acl-devel, so that it matches the Upstream: link. If the acl
maintainers ask for a respin I'll align it with the attr one and update
the Buildroot patch accordingly.

V2 is here:
https://patchwork.buildroot.org/project/buildroot/patch/20261210140843.1421767-1-giulio.benetti@benettiengineering.com/

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
