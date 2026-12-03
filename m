Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F18606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 20:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RZY0wB7H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A629F860F1;
	Thu,  3 Dec 2026 20:04:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cNGH-eL3rINM; Thu,  3 Dec 2026 20:03:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8358186042
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796328239;
	b=DM2z4EY9KvksBb2gJMTBCNGPtsyDa60dBzH54LWAZVEwYp9cZYRtbeLYGaw6GBYNYYN/
	 smwHHi2LzgQ0SqO75Ttal1pr0K0jOUQ4g9ACySOGbZ3vG3EegghxWO0YzTb32lHHLkfG/
	 AIFXrGr+QkRA3uuEDYyZEYsScARvXZwuKwv+PLLme2cMt5XKW3FZxCsXdj88pJ7E+vyS4
	 PQMeM5E3OV0POLZthrxnZtLQEv3PkVcHIYo7fI52/jLlymvb7/U8oRCKHGEMkjfArgrG4
	 VFg5mnzL4Pl9ouTEU3Fx1faK704V6qESU6Xm+ciadC+wiVRPJW/XB9mlBKxnzJVLCDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796328239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=fQKWoIuOrx4ewINx6g8LCKmos2DSnfRksYUBPREhlwQ=;
	b=p8KHAtmI3tA1alvyfgleqVzYNqZKGbgB9WVvJdKsjREeETa6x7rVYmTsS/cPqCJVTqtu
	 0SfH7Uhr5KD4INstkcbpEDzoPsGCDlIpPuOO1SJTGtuImnHSVy5YvFyiJYVPAaVeMdKeR
	 39sVfiCD81G0j3tuj7cAhSzgP9xu2tBz3a01fHHfSuvFPWbTqBDxv7YQHfBN6VsHPdGNx
	 +wQCKfwfutISOupOviEby+nirLhjQfmk5N2zjbBTOKP9jrzO4Q+z6+Kwl1dU/tz8WeNS5
	 vjqSF293zFwdfg7paTHGHtCyLp4/MHjPwuXD4M2edxCegCdh+MRzNzaMzlcSy42Sctw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796328239;
	bh=fQKWoIuOrx4ewINx6g8LCKmos2DSnfRksYUBPREhlwQ=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=RZY0wB7HK7DmvH8MHFK7SVdLV0Ct20a02vOblnHTVNttzwH8TwkQf7S75Qk4g/2Do
	 DW6FvWX+VwED8K5V7LgGd4jAulYSfxdYBwp1ja/tvomBCj4ZHE4b3AjPg3Uvt87/te
	 8Ga2ycJg0GhrQfoVRvonaPbuiRuLtihZe7iBpWo4KVh2POxErYRaFMwqwcBlKGB+AQ
	 b+DZr+ISfLqnxxCpaxz/QCvtizhhUx88SYmwk/a5zGVt8Vu+3B1ihjx6YFFgSwHd3n
	 c6ribnbxWLrN9jgUH9FmQVYtbyvyq6EANKfL6EfsC0JVsut8PZgHMoRoMrZmgPChjs
	 1y6LlvxeKc+0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8358186042;
	Thu,  3 Dec 2026 20:03:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 48A279D4
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:03:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3A666400E4
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:03:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qi10cT6Wqv4C for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 20:03:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 69B1C400BA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 69B1C400BA
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 20:03:54 +0000 (UTC)
Received: from [10.42.0.16] (ip-109-41-112-93.web.vodafone.de [109.41.112.93])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 24E0C2C825E3;
 Thu, 03 Dec 2026 21:03:51 +0100 (CET)
Message-ID: <ed306f69-099e-40b0-9024-dfaa57c21597@bubu1.eu>
Date: Thu, 3 Dec 2026 21:03:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261203051641.2638676-1-james.hilliard1@gmail.com>
 <20261203051641.2638676-2-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261203051641.2638676-2-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH v2 2/2] package/python-charset-normalizer:
 bump to version 3.5.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 06:16, James Hilliard wrote:
> The relaxed setuptools upper bound now includes the version in
> Buildroot, so the build dependency check no longer needs to be
> disabled.
> 
> Disable PGO for the target build. The training step uses the host
> Python to import the instrumented target extensions. When building for
> x86_64 musl on an x86_64 glibc host, it imports the Python fallback
> instead and aborts the build.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to next, thanks! (Which has not yet been merged back into master)
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
