Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E5D606A33B
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 02:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fTBgJ1hH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O7q2feSU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F30BC60867;
	Sat, 26 Dec 2026 02:22:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pWb-sJaMw9QO; Sat, 26 Dec 2026 02:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 291436074F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798251772;
	b=X6gK5PojBgiUcA1182wfR+3QGaKzkwVQfsv2l+qByRUsRz/jFOBTSJ/Xl+NHvUqMqfuD
	 SgSjujHNkRgT9WlTOhYlzPCdOf1eWy1CSM+A2QOE6GJMEcGyzS9dltEvZZvUGxzOhr+PX
	 8HAvVge9PIFqBCrvm55v32UAi8W5FqcKuYKC7mngBBo3rwLEoIvdizwLA7YMuRhm6aWPq
	 nVtnBGm5sXxzP/7ZCC9qWnuzuGLz84Hu5la4dmJJDzH+b/EVfEZNB6wpleEnw8Z8XaaUb
	 C8XConpjs+rC0k7ZcM1NEK7uyJDvJs4AK17LSD97ukiMy+3j0aGMWVL85gMReV23ECQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798251772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:In-Reply-To:References:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=WGc9hzyroA/REde5xTU/3NrZeD0+rI7F4hlfbjM6mpM=;
	b=AqbCBaP2m9fdkUJviP/Ku+mSOq4ZV3uRfL902rMSEzWCR8tzF30Mg7zJh0NuMjLapEj8
	 AvID/LRBR3N6FjbLcbsmebAYz5MunzTLHjJzJyde/pYpFW5O/ayiLb7mxr/dxEaFuhtSB
	 fdcoTG3l+FnO12X69oT7bagVvaUBkFwRrIKeCRuvSS3lHhKa1B36z3yvaD9NB9z3/6yUK
	 8yrbKLdiEcVGI7wO1WciECQB3mIibYtvFWTGDbccGl5g7g+HJ3SefIGv9q3DNOQPTy7IX
	 3mbPldNaL+s0Mro4xGCivCvlGv1Skcpd2AC0wdtksrtOwUojaZ0jZTyn4/pwyqzRB7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798251772;
	bh=WGc9hzyroA/REde5xTU/3NrZeD0+rI7F4hlfbjM6mpM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fTBgJ1hHyY5i1H9v2MVncphhJ6lcTb1OJEPzTlwHhudXeoelPjwoorHD0ezsaY/of
	 HuiUWFuJjYWqW1JiGfHOMbkFDIsW8Z1jy3Tu7gxlKG8fbNVShpWYJaPyfqrBG1idIC
	 rR17UU0Buc4UN6/hun14mLcpaoA1KAm7NhQN5GG+so2F1qDuC2SFqYk//xA0lYWQQz
	 OhYkS/QWap7WipkWgCUXihHhkEuJWp8LveesCJ7orUE72jICe73U4ljC0Vo0iV4O+H
	 V06+DoVIkdusLZYg16NM8iY9jzMF2+qU1k80l1rXJZHykFpinzJdKUx8Wx7D8524Nl
	 xL9RTJpbprDzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 291436074F;
	Sat, 26 Dec 2026 02:22:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CB0DF6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:22:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B160080AE3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:22:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bClvXRJS9wmD for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 02:22:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 36F9F80A48
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::635; helo=mail-pl1-x635.google.com;
 envelope-from=jeffy12354@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=O7q2feSU
Received: from mail-pl1-x635.google.com (mail-pl1-x635.google.com
 [IPv6:2607:f8b0:4864:20::635])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 36F9F80A48
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:22:49 +0000 (UTC)
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f71743cfafso23414055ad.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798251769; x=1798856569; darn=buildroot.org;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gkcJuIDFSheQbquXqWPfMipc6v2eL9ZUIWFDyDslygQ=;
 b=O7q2feSU+F+uoLW+1IGcvWwl6rGloMjsyaeNxxzBatM4B2J48QglqTeyNV0xh3g7+I
 8WuEM8m06t0yiwh1CRbyPFXdD2zuwEVIf5rALzUkRFGI9dEI+5AT4UePN0qArZqyCg4b
 s771fUP/5BS6eqHozw/UP0yRGBjccsB3XEz070ZRor+kResvVWUcAdSV+Kqj4NrEUVRA
 ivtwndSWE9mSWcUITxj3mbSWK9dvaYqxFrnrq+yy73PhV7qarx30SwEhs3QGzDwHeK17
 SZsQ81ZfCv/Dsv8kE/mh3JSwbAxrhFgMroMNIgDKZQAdl3ZvrtzHoZTEml9Mjj+bRrma
 UEZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798251769; x=1798856569;
 h=references:in-reply-to:content-disposition:content-type
 :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gkcJuIDFSheQbquXqWPfMipc6v2eL9ZUIWFDyDslygQ=;
 b=T9+gIt0D9vEO7VBnRVMvQuUEQ7x7TZjs0vis+3EZwWalKEJa9FnGTGvptvencQh6x3
 ss2IO7aPPuRm0qhTiYMNZ4M9nI8w9eIFlt8XpNVFxNMqa1cf4zwC6onelreCipXGbj/M
 2TlkQ6CbMbHiWfxDCfSBQ2/yGWejOo5FVxpq6pfYZnWJvGDVkUCCnWuyAlBRMGc8apIz
 Uwa8SSSSDdskB7pW15dPFxw9YRF4Xql3O3m0aSbbs+3zJqxvpAEVBq1i4ZcqJYFhslQp
 RP46E00qHtgFInyoqBxwBav6Ehnzj7ikjNGydGG6lgmoI8HkJt1kQGx7VvjRNCJz6W1J
 3vkA==
X-Gm-Message-State: AB4q+uE+tLe0S8U8NdBs4zfyCdr5NywuT58l4l2cCV7BRG6gcBM1JPm7
 8qw0VR0qohmqG4idWBu2KT6L431ATgTrd5jYQG0ogHnP0Lh/NVYtHDElH9TFyA==
X-Gm-Gg: AZFdTZczFQsvav8rBxyvUEJW+6HwekpULcJRdylQ3qmLLR0JZ7ODsCRrJ10wGxv8iGO
 8d7chEH1tAiSfazKNCgWplBY9vywoJ8fwU8nHPayJRjDtqIjcZ7p9xmZUjaedp7q5i9a73/AbJ5
 oQJ5PXHszOjk/b9AuGkbqNI6i93d7hGy5KLqCxXDaW4bsUgUdjTYPqLFu+xrBp8zdRvVYcfSipi
 SVNsLT7MT5VSIzcPgGmVf2okAFUolmX65sITTJwFzbJEIwp08SwhqycL911qnMNflh18LechrGK
 /0cGnsFN7ByMGYuz1B39THnwcdcWOXCx7iz4QMBu2u/Mj1a4JAlttPFyef01jjj/NoDSttMuQfP
 qyn7sOdVONu+9u7XeoPA3NiWtRc/3itxAZvOSWC5nYxOH0DrQvDDKZDOVl27V/C8ezOcvDhyi91
 TSNpiAGXFWd5ASTiNZZMZwTBhpFlDzqOSvSDCetDBfum8jr6X4vsmqNrk9/elOXmHexKRGLY+QS
 arAZst4MTo6Fqn++v4YPG7t60/WzD6+NrmkioySaeKpy0KGwNVAwiVKq1p4uKdJumc4Rvzgalag
 6Sitia8mp/GOAFYqW9EEVoSXSuP7Y8n7BMCFsFSqt4fp8ZcvqnjPH9yqG9Xteyi9eoPVMF56
X-Received: by 2002:a17:903:1c9:b0:2f1:767:6f76 with SMTP id
 d9443c01a7336-2f7722c9bdamr125093765ad.28.1798251769068; 
 Fri, 25 Dec 2026 18:22:49 -0800 (PST)
Received: from example.org ([103.197.30.140]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f789e4669dsm68776905ad.32.2026.12.25.18.22.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 18:22:48 -0800 (PST)
Date: Sat, 26 Dec 2026 10:22:45 +0800
From: Jeffy Chen <jeffy12354@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Message-ID: <ay8k9Zryt_JQn24O@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay6Wr3_TeHKSzKU3@windsurf>
References: <ay6Wr3_TeHKSzKU3@windsurf>
Subject: Re: [Buildroot] [PATCH] package/linux-tools: perf: strip host build
 paths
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

Yes, Linux 7.4+ already fixed tests/Build upstream. The DOCDIR path in
tools/perf/Build is still in master, you can check with:
  strings output/target/usr/bin/perf | grep -E '/build/|Documentation'

I've sent a fix upstream for that.

Thanks,
Jeffy
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
