Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDFF606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 13:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n2Te7bov
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A94C80DB8;
	Tue,  8 Dec 2026 13:36:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U_KZIVQ6YmO8; Tue,  8 Dec 2026 13:36:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B3A980DB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796736966;
	b=k/ggZSJDLqKDEgY+7Rnd0WEOn9DFIQH7dnD+lVzpqxEdOnEzLFiJLpccIELOgCRb8xH2
	 pgfu4h8K7lLROs3Kuj5qYLbMt0zLstpXl4Y710z85zRkk9vfpqdXfPkUN0Z1+hutHMipR
	 Eue6EB22XjidEHeRC08utsAMufrbu7vMsxgHxjd29eSnJO70wRC+jPhlQs4Fq9wEhQJfg
	 1aJ8qZ4cU/UFxSZwnMHebWbdSjONQO7ICl4jisu0rg4dtAhSZiC9BJrea0XSYe56E/B0u
	 z43Yca1SkEAxVWcVx2hrl/uwmiLPGHqbzHxcqiB4+u6KxJ7ExDjqoEW6oE9SX3iIXow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796736966;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Cc:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=CrcCGPMHk1UpLH8CNg+u1/0khgDls5xz6depgNqbnGE=;
	b=ZoLCbj9jIHxCMUUrYMKzwNt8a2kPqP/+Ukoh+qo3WwePkMJYKU0qGByjuxF9CWqPqHzD
	 IYP3SLyugLcGhuMsrNrujTpuZR69QD/EsZ+99OqAJoEzjEXT72yFcz2dFGm6exJ40wG4t
	 PQp7/38Cq2zsXhi/2clDibd9HzroVKeBZ+NlI7lAYgJSORwDOqnG/Wk45d3MPishfhhcX
	 Kxiqa5JV+q/tMsnUbo905OzMAGYo/FZfgtjZG1Pat+k8dUPwb4sizCtX475zenyda1zml
	 EkBKt2syx1yt8i0a+sKo9a3jcFRzUy1wIX8I4l5gS1Q+ja01Cjtr5Wc9/nnNSBus88w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796736966;
	bh=CrcCGPMHk1UpLH8CNg+u1/0khgDls5xz6depgNqbnGE=;
	h=Date:To:References:Cc:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n2Te7bovpyN+L2mKtlERJMiKf6FS9SzgFfL/vdLT0VawIG+2/YoxrDQVgNB6RtXgU
	 cGBW7RBcKcIhZCnHCmYxv8YGpq4FhmastNWXIpJGK9nNYS2OFJfg/UaQA1s51A5WZJ
	 9a94YOucnhlqut3041QAEAEEt1ugWKPPKQArYjhSXuqCRENEyVC0q5vS0cAd2QQtwn
	 sZSxjoKHUdrrfSpKXg/VxROerjH+ScsW9gqBztoFrTHu+BZ5OUOLvkKNkTOxLzb6wR
	 wuJC6k2P1ZallpdwCoTAlYqTM2gbA5OXvHrEVw6EisedvPvN9nF+BXGcIJhiNPxQTV
	 gePIzT9kHM5qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B3A980DB1;
	Tue,  8 Dec 2026 13:36:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F0FB1BF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:36:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 34FB780DB5
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:36:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TEqyoiOQBBgN for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 13:36:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65F1580DA7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65F1580DA7
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 13:36:03 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 2ECC32C825DA;
 Tue, 08 Dec 2026 14:36:01 +0100 (CET)
Message-ID: <01517521-5eaa-4028-8e9f-c12e8e03a26e@bubu1.eu>
Date: Tue, 8 Dec 2026 14:36:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
References: <20261206185228.366739-1-ps.report@gmx.net>
Content-Language: en-US
Cc: Titouan Christophe <titouan.christophe@mind.be>,
 Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20261206185228.366739-1-ps.report@gmx.net>
Subject: Re: [Buildroot] [PATCH v4] package/nghttp2: bump version to 1.71.1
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 19:52, Peter Seiderer via buildroot wrote:
> - bump version to 1.71.1 (for details see [1])
> 
> [1]https://github.com/nghttp2/nghttp2/releases/tag/v1.71.0
> 
> Signed-off-by: Peter Seiderer<ps.report@gmx.net>
> ---

Applied to master, thanks! (This is bumping to v1.71.0 not v1.71.1, so I 
fixed that)

@Stable maintainers: This is not marked as a security bump and upstream 
doesn't have any advisories. But looking through the changes, it does 
look like it carries a bunch of security-adjacent/security hardening 
changes to tls and core http2 code, so maybe this is a good candidate 
for backporting anyway?

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
