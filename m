Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6612F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cT/lt07G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OdEGJgaT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4319F81095;
	Wed, 23 Dec 2026 22:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6KiIOrFPJpqn; Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7A44380E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066704;
	b=PyHlOV/5iwe89GEoUMD1TjYINQs9tkwQuf6OuZqXhY0lF0A51ZUMT1sQjzNe5cTl4BK4
	 0Bdjy2rCMDxPgZ8UxGRtRUmj07W9qhzroRTnKwJ668yk6UXlyxjeduMvvpGiekYSlmV4U
	 r4BkdZni0VEZZ6o64g5sCwlwAhnq+6ZymGGU52l8HSUMvtzSH8YMFdbq8yLrkO4LY+1Az
	 sVLivdtnGvwg9gpIlfL3/zrWfXoLbNxRZd0YJaTtsESDsgm/tG7VFDsfP1KYCLZdmAnK5
	 ysvdZfW8goKpTjSHSv0au/l29OSwaMEs+TjBix0EPMa7i4S6/H1lTKahTnoZI1sV1PA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Y5oZnsqN/ieFD2E3VpSCGwfX+3OqD+rxZ9a0+pazZ0s=;
	b=OGQ4Pe598hKL0IF9JCj/1IT/2C9WjmRoX8OzkGIWd34mKXd0SwWQhTuUAchUERRL4J3q
	 K+zhFeNsP3aHOyKzyi3oJuJWOUzyJN0S19OzRFfS1O5d9pHwOpeAhKSWYrT7ok1R5sDpZ
	 DSYnfZJQu3v+N5GVq/K6/peWT/kf0e8gRztTc410SiaGJS/a/ZWe+KcKpAlQggYSs+iIq
	 V/iGEUMoKlio6z2l3lD5L040OrYcSqvt6k713I04Q9JqbE6fRoF6hazB9NRxLs4YOpNzV
	 o/Ec1c7mfJwEWvqQYjvsJPNcfj3fScPqVgp7Lu3gjvN1n4kYfDd/R5Hjl/xWXvyHgWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066704;
	bh=Y5oZnsqN/ieFD2E3VpSCGwfX+3OqD+rxZ9a0+pazZ0s=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cT/lt07GuKkCiHajFX4eQ7GlJlfj2CsB5kc8TY/8+0R/MtD3Q8VFnKTKykLoyVdGu
	 JDIiyS7ghtc9PZu7I+pp31vhmvpxw9VTnbRxoSs6eKyo0LObJ4VvniCFozhIXKRuOx
	 aBLswYFFzxqH6/aadCSHE282QrAyu8sg/H2pLjFzy0L5bashGWDVB8CjG24cI2umF6
	 Nqf9AhhNVGtvUBdJxxFHRHhuJBOwiWhGQca6R3d0z6DnOskuYGEjt2AZmzZUtgy+Wy
	 184x+hFJWbGRlskIS7pOG55Q0Z0Tsweyrg3KyV6n3oeJKJoSapKI38LudvQgLHawZN
	 uD5tIJVhbCu1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A44380E0F;
	Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E48F2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5049740149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ufZ4i0NQGmgv for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 654E74008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OdEGJgaT
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 654E74008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHpxShn6FSE1gVHqxPweN; Wed, 23 Dec 2026 23:58:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066702; bh=ExgX5rgW4JTMzCE94mupJLzWQjopNfNg7kTlEjcQPAY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OdEGJgaTsYwpipleS7Bz4z/Jx5xT2dF25DQBjGR5c0oUa7zHI5xFoq9SCFZbxRnB9
 VNXZvz+/D3T7BG4kL4thzskYi8dly/QZYbkW+4vqMLC6sCErdpO4F7c17npXgidLwi
 wId21rMJTMgewbQSQjtHno0nTq+zTF1ZWovvjNmvwN1j09kg5EsO7xDv9539X1+4eD
 ZhkAErpD6DE3qs6hUyIjXq+D+sY/RK7ypOT/QFar3PWnVcqCI6Pb4G30ewT+dkMj0F
 vOygmA9EeGTjLkWCwRUOq0mcbJ73RLxtDbcZPbn7W41uhnx43gv6c59/4uTbb+WsSZ
 +2oVKmL+5RRuw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Charlie Jenkins <charlie@rivosinc.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250410-improve_merge_config-v1-1-13805f34defd@rivosinc.com>
References: <20250410-improve_merge_config-v1-0-13805f34defd@rivosinc.com>
 <20250410-improve_merge_config-v1-1-13805f34defd@rivosinc.com>
Message-ID: <179806670204.962175.17633323053151073818@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHfir0aUCvcY9kuv8C+kS1R0OHyEpTfcvVYzKCcfKL+AnZsZ7jF0bnGSLb++iSbfcnO+7dvrzankT7Q03pIM9QEdIPuEfznpo/r1GAB70ZuI5qqBy0fX
 8vxjPXqV7yf7vcBjj842MiR+lB5ZsCqr5kn9ImwTzW1dtHJWAShhRkpPYoRCmXiXeYBoHJZU3XPw5r1JRgGJGdZC9rtEuzkx/QYfkSNyo3FGFJWDbCnKayp6
 0sCBMCb3abS9umJ3UUlFrxOWpUqanF8oV4vZUm10hBY=
Subject: Re: [Buildroot] [PATCH 1/3] support/kconfig: Support running
 merge_config.sh from a different directory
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Charlie,

> +	cd "$BASE_DIRECTORY" || exit

I ran merge_config.sh -C sub -m -O sub/out first from the parent, with
sub/out already present. The option parser checks the directory before
changing directory, then resolves it again under sub. cp tried
sub/sub/out/.config and failed, but the script printed success and
returned 0. Please resolve -O once against a documented base and
propagate the copy error.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
