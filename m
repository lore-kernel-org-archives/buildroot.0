Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCE0606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DsqEAoCH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED75580E65;
	Tue, 22 Dec 2026 23:55:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZ2q9JILIYmK; Tue, 22 Dec 2026 23:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 13BAC80E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797983759;
	b=CwEQwSav2jrmxqtikucsaiJWPlEkGLxVMZL6dHapyruNxi9ALjn9c+1Bhrzo4AVUvWVh
	 PW+kJdYKhMuD/X1G5J3lbFwx58jvuJV4fn9sJstOaV56pgyWtYH0tr/omJsnixZ74KVy1
	 Nr3/E7eGMu8WmbEPVbGDKJPKIykNo4Wy/hneOCi/LMrAiVIfTT4vTNSkGToFUTCF0cSp6
	 MGyC7ybN6tV5Iduj6PB3RWt4FYW8xjuRsDiLq2Jz1mhO89lO5WmzAgY42Sh9GtirWl2mB
	 FWyWGFjqOfbb2IMo7+jnJk/UzxA2A/XpCsjO2dmmMB/qx8CcG7ovlrLpyVEkGudtNqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797983759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sFoLPHD0p3Ikgo5VCWlwSfSa9wJ9GmNmy8lYE/6DVpQ=;
	b=onG4IqTW2O9kxcK6xggQ41xbN9oUe2Rkcf4ZQik1w25T48LCpe9/s0bWB8cimFvYMZVR
	 jD3XzOQ0Mky8Ich8G0yoSbLN/5ifBqnmF5ZUjPjwmLLrsIG/PEnh8P/nk/RA2fy2MKGyc
	 tVAZh9S1OEYSvDRxKUx28ebwChXdchtI0KCkelpa24zfq0euuFcrQx4u5dHvNWyP9d+j5
	 FIcjnv5w8DS4TusoK2rJUhHhSYQ8uAtE/h4N3st+j0/lI8PrXi7sMJiV6pt7E7B5b1yBP
	 tvl1sSlmklYCQfp5gF+xBeVJOm2LnBE2JCmlv6cK4zqYQeOrXwWLgW+Nd8giNfcly2Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797983759;
	bh=sFoLPHD0p3Ikgo5VCWlwSfSa9wJ9GmNmy8lYE/6DVpQ=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DsqEAoCHqCjiqmuNFBPYuXiLJoQXTbw2Jgz2NrOcaWeya9cUUF4MT3pvRS8JIJEyL
	 OMogr2n1Wc0OC1jOUOH/6sNf6zKkMPeV2BIwhy8rOoCUMiVilXszyFiCSeBAylmViH
	 l3LEnvNRJZwrtOhezihiN51FjxFnRKmPVp0xspDUu+jPb0LBxfDUqWgTCQOzclTsBr
	 NJsMUEKPdrJgJHUHzdLiBjLN98wMwcPYF/X3XcO2GnI2ePRmPfkSlEqrghNS3E9lvS
	 rEsiyxmVSsxoIJbuiQlnH+qEDopgzJedoWPdhCd+TvhE0bHFAyfj9xGMx1cX+GaCak
	 zulDi9oz2XwbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 13BAC80E76;
	Tue, 22 Dec 2026 23:55:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EF9A6352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D66DB6070A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 36ByuO2tMYXx for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:55:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F059D605E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F059D605E5
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:55:53 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 54A2C2C855A9;
 Wed, 23 Dec 2026 00:55:51 +0100 (CET)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 23 Dec 2026 00:55:30 +0100
Message-ID: <20261222235534.478811-4-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222085458.217376-1-giulio.benetti@benettiengineering.com>
References: <20261222085458.217376-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/python-daemon: fix build without
 host-python-wheel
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 09:54, Giulio Benetti wrote:
> python-daemon lists wheel in the build-system requirements of its
> pyproject.toml, so the build fails when nothing else has installed
> host-python-wheel beforehand:
>
>   ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>           wheel
>                   wanted: any
>                   found: not installed
>
> Add a patch that drops wheel from these requirements, as setuptools
> >= 70.1 doesn't need it. It can't be submitted upstream, as the
> python-daemon repository on pagure.io is a read-only archive since
> pagure.io was shut down.
>
> This issue has been present since commit 13b242fdaf77
> ("package/python-setuptools: remove obsolete wheel dependency"), as
> host-python-wheel was pulled in by host-python-setuptools until then.
> That commit is not part of any release yet.
>
> Fixes:
> https://autobuild.buildroot.org/results/85a798d64e856bb76c6350766e666b6e241fee1b
>
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
