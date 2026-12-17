Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC5A606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 23:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JnfkoJS3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7ECD40F83;
	Thu, 17 Dec 2026 23:46:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U7LDRhtdsK1T; Thu, 17 Dec 2026 23:45:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BB9AF40CAC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797551159;
	b=pz6ZenX5aWxH8Z96FMZEN77I6ReJjwxFqEWACras6BgbicrlYO4+fTtUDi88s26bJaRj
	 Cn0nelpaT/Q0gEqdjOGhmk80hXs/Akr+avXWxlF0gu/DqYCqEUjOhpjAXy/eZvWbUV4Hp
	 rj1wE+hzTZedvCV7nepcuPGNnuDYwVRg5YFrHdjpNV2eAvrJiQ8SyUUGdgUqBEGMiMRHK
	 d0qR8Z8TXSiDuKaM8Wa90p+d9Pbky0HeyGiABAjPw4CgvZHo5dl+kkEw8BPVTVZLL2Z61
	 tQ7UmPms5w6CWoSw5fgx1X80Bpu42x8Y8lsT6uIaYMFd0KzT+XIuWoSjT/hbuVgYydQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797551159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Lnn5O458Fh+oCmvjfq9ISlUgJ/jiN7+1WTtoPFuXuGw=;
	b=eug4+Tl7HSpaaNKJsuvtHql2eQg23mERhfa9bUYdNotXBDJLY5u0WfDVmRNc0vmTGdK2
	 WW5Dclg/4rc0bAhmt3159JzcWzZEj4g+ryK+He9cCTscVL/9Hfm4RZdoyQ0nqkPirU51U
	 xPJulUfU/IKQ2EffClJyH6/mhgrYyDnz34/kc29xkQjAO+mUSLJ8WesZH+5Ez9zv5AZg6
	 vOecDavjAQwPBaC749jPLIpMOt8v9zYo34gDNYmKmHTVKZQ1YDU7llzo8Ru7lpzQJh1YE
	 xy1kxR+XZpORgnj1ETimGBozReQ68XOjXxorohBFZdPt6yLk19L5hxBHgj9KPOWAapQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797551159;
	bh=Lnn5O458Fh+oCmvjfq9ISlUgJ/jiN7+1WTtoPFuXuGw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JnfkoJS3QVZs98D0u7kC192Yye1tC5a/Y9MAOWXBn8VU9ywLWHSfqtXRvijTQ5r4O
	 cvfTb1mn6bqThaH5gE/uZ/keTCk9Lh5vJ2gC9utfrMlqbxSoy91useDPfKyHvI2nhT
	 IBYohIeVnR64yZKH1ULDZ/7XYcy6xiiPyWqLtjW9nqOeb2adZ0k0Dlc1ce4QCslnZm
	 ts2cwgmf1xAAj1281CsvDoK8M3nnW9Mx6W09s7LZJiM9wESKODIL7sDFuicUBE2xcP
	 +Hqw6BndREst8HnE+HaIqHdBdI5EPpeWpDwODI+/l8s7kf5LyXqeWypdvDLmj23pTw
	 JfrNyY9D0DnUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BB9AF40CAC;
	Thu, 17 Dec 2026 23:45:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EAA82C6
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:45:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CA45140286
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CQE8A3fe_HMB for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 23:45:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA3EE400F8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA3EE400F8
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 23:45:57 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id E6B7A2C80CCF;
 Fri, 18 Dec 2026 00:45:54 +0100 (CET)
Message-ID: <c66de625-9049-4d40-b65d-f699f8ffa35d@bubu1.eu>
Date: Fri, 18 Dec 2026 00:45:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>, buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fiona Klute <fiona.klute@gmx.de>
References: <20261215154930.113166-1-andrea.ricchi@amarulasolutions.com>
 <20261215155955.120438-1-andrea.ricchi@amarulasolutions.com>
Content-Language: en-US
In-Reply-To: <20261215155955.120438-1-andrea.ricchi@amarulasolutions.com>
Subject: Re: [Buildroot] [PATCH v2 1/1] package/python-shellingham: add
 dependency on host-python-wheel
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrea,

On 12/15/26 16:59, Andrea Ricchi wrote:
> Until commit 13b242fdaf777fb85fc3bf10ee77007816954705
> ("package/python-setuptools: remove obsolete wheel dependency")
> host-python-wheel was pulled in by host-python-setuptools.
> 
> shellingham still lists wheel in the build-system requirements of its
> pyproject.toml, so it now fails to build when nothing else has
> installed host-python-wheel beforehand:
> 
>    ERROR Unmet dependencies (checked against .../output/host/bin/python3):
>            wheel
>                    wanted: any
>                    found: not installed
> 
> Fix this by declaring the dependency. Both the target and the host
> variant need it, since both are built with the host Python interpreter.

I just saw this commit now and while it was already applied, I'd still 
prefer this to be fixed properly upstream by not depending on wheel in 
the first place. It's not a dependency that's required for building the 
package, so shouldn't be listed in it's build deps.

Could you submit a patch upstream that removes that dependency? See i.e. 
https://github.com/pixelb/crudini/pull/115

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
