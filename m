Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56204606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 23:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=otdK/2YH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 24AD460B72;
	Thu, 17 Dec 2026 23:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8ZqTRm5Gi8Tl; Thu, 17 Dec 2026 23:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3BBD760B7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797551041;
	b=JCIlrj7tA47ZNtPQlenF6aOThk7zVN9NWuXsDXPz6zdfIuvTdbKEk7rQgXhyM/FABgZD
	 1Ey+mUudLSktVW26N0QB3a4KCWI7jAIqj4+th+YElHifmFz5EDBG/JVnr1Yvrm/jehznF
	 LWCbdzkmvzYaR28VyJYLF4LZfuSP4EJl/YZUDLc90eGlnPq9LeZJS2SgW3510ajxpYEo6
	 HLk7Ai4IAv10CvA31iHrdczzA3Z0AYLmwMT4ZlW38KUsq/XueOENADc0CVg710DhhLOD1
	 U5b2IaObTuthbqI5WMIyWnnoilu8afRSFg+Xp8hEtZYViAEVpzS6mQryVV2/x9CHLYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797551041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=yBjuhYoLVgEoPiNdN3BwzsJvSfcC/bIG9+ollZitSPk=;
	b=kcSgI8MqeNdICp0sQBZUWnQuR5V4/bEMm6kRwFpZODYdhFOic+oCefNdR9k/4pjzqLwJ
	 DpxLBnp+bVVeM6+HnC2zQF+sUgN7tiSI95fpcrH7ptAIg8TPjEIarQgdm5dwzk6a5Dknr
	 dePPA4rLi+NG8uwRnApd0bSGEPk8B9GTTQDKT+Pg5Fzl/owiukuEdsm2iBewLMtzizU0O
	 kZls+oJtepecs0DBxFDsQ/6RBcZNs1VCRq+N8ZZavHm2L1be44w4t5aWsuxubfB/j5Z4r
	 Jc/vwh+jBp6kqHiWNmAP9Uodx3wVwTooeYhIT3c2xBaEiiffvcqsbcZl7gOED9Grutw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797551041;
	bh=yBjuhYoLVgEoPiNdN3BwzsJvSfcC/bIG9+ollZitSPk=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=otdK/2YH65TU23eSyTOLrtRABQLyAzo+b2hLF01Ea0nagIuCzkgaE4RKoCqqHroos
	 dOPwnVclNyBJMk+8ptnkoBtLkSr9tGknurdIDvPlFLBbjVYeTwFy46nSKXU/AXhJMe
	 gGpgTlcrl41mQ46FCSdePlWqbsN31x6XT0Us8IGp6lEV+33eX8ZAkH7Bq02/YTCxpm
	 RkVcSC8TgxrFn9gO/JtQreGywDPIJ/woFsdmV06oYFMS6VPfmNTM4ZmTSmqUPWSkiR
	 D0R//ybxK6L2VsGEtC2BJOqX57BNXH2yb3ghi2R0Hbed10l6Jri2+5Bfr2WCK5f/wZ
	 yivu5iZ1H7boA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BBD760B7C;
	Thu, 17 Dec 2026 23:44:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3CA10D3
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:43:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 22EF082203
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:43:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r6V2aZYRTQYW for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 23:43:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2EFD0821F7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2EFD0821F7
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:43:56 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 742552C856BE;
 Fri, 18 Dec 2026 00:43:54 +0100 (CET)
Message-ID: <c0dd8884-d671-4757-a688-94dcdf68ad5c@bubu1.eu>
Date: Fri, 18 Dec 2026 00:43:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>, buildroot@buildroot.org
References: <20261217001555.369308-1-mr.zoltan.gyarmati@gmail.com>
Content-Language: en-US
In-Reply-To: <20261217001555.369308-1-mr.zoltan.gyarmati@gmail.com>
Subject: Re: [Buildroot] [PATCH 1/1] package/crudini: add dependency on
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zoltan,

On 12/17/26 01:15, Zoltan Gyarmati wrote:
> Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
> ("package/python-setuptools: remove obsolete wheel dependency")
> host-python-wheel was pulled in by host-python-setuptools.
> 
> crudini still lists wheel in the build-system requirements of its
> pyproject.toml, so the host build (host-crudini) now fails when nothing
> else has installed host-python-wheel beforehand:
> 
>    >>> host-crudini 0.9.6 Building
>    ...
>    ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>            wheel
>                    wanted: any
>                    found: not installed
> 
> Fix the host build by adding host-python-wheel to
> HOST_CRUDINI_DEPENDENCIES.

I'd prefer we'd just fix the package than needlessly pulling in a 
dependency that's never going to be needed or used. I've created 
https://github.com/pixelb/crudini/pull/115, could you resubmit a 
backport of this instead here?

> The target variant is also built with the
> host Python interpreter and has the same build requirement, so add the
> dependency to CRUDINI_DEPENDENCIES too.
> 
> Fixes: https://autobuild.buildroot.org/results/f5ac0efea013644d7346201ad109c7e3fe25c96f
> Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
> Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
> ---
[...]

I've marked this as changes requested.

Best,
Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
