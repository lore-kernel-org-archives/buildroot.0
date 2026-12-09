Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C80606A6A8
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 23:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PTJhGkrk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1193E6126E;
	Wed,  9 Dec 2026 23:51:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rU4VxbKVahEA; Wed,  9 Dec 2026 23:51:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 064EC61266
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796860286;
	b=UV52pSWEURU0tWbSjD+QutI6nvkp1Q1E7G5gPAys9J4BAkcVolxRRjy0RoaeSr6dXvMU
	 /QlWIasxEy2Kct2LAt+1XDfdPg5Q7Uae0ljN9ak5i3YYdmDql7t5hNHgyU51N2BFprUjq
	 vB1mZm6R02sp3rzx9L5VVt0QdL/lZbNDfWATr0/AJX8HhdlUCmHD7GyyfC8FrRaBgSm2+
	 OzxtI+gXz5HzDqm9TXxshneQMf59WPVwizVGIX3PtFFXY/IH8WqJiiZsZEBysH9+iieAm
	 9EZolkPHeLR7+wBauyNdFVuaIB61DkT+npvlvYp8YzoCtsB6M6tKXplQJ6oEHCgnRwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796860286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6WIESMwT+V0HCSbCvOGeEphGLi95vFjxNiihepGbgqY=;
	b=eROOtndwCLCfBA/RhFndDB8jOIMp8gM4cjCab5H93KnvzimDwp6NNkuDN6ld0m1Br0X+
	 lYhsbqTE9oeTmpAFfDGVk3sO61f9h/I8VtOHHThU/54oIo9ZfTH+/WF3JmsYISiD3Lmwd
	 cboM6FP6oWeuAMPj1ZW5EmrIiomFnje1aPJd10LNr6ROBKg/ZSzC2r6HPsMiQ17Jj9rVd
	 zkVfAolcXPN2Cof17SOYpve0Q0t3/DQaBgjQMjqIgTmrmn9FH6RmMqWOo4JmVx7cDITL4
	 SnL6Tzn12TtYcnlGQL+D5Pxd6zeXoZvptoe4CnStHWTjpt/UDL6huCSu4J6LzMfzIQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796860286;
	bh=6WIESMwT+V0HCSbCvOGeEphGLi95vFjxNiihepGbgqY=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=PTJhGkrks5odjtvSSVon6xXFxZGE9dn/C9iq1Kv9VfLvpMVXjHH1zbxnTd8HjqPqY
	 HR/gX6sYBbrRlrQqfvU0j3fxIdh9Y7pTe64qXvBOFioIdnIJqAo+Ywjyu+kTCmEm2m
	 VvdWY5ZkCzo6UrKqKs0oojaSng2lObLBz4dHtj3GkH1ciB7DcyR9MQ7Pk7CjBCbzjC
	 8WGGyS769GMpXad0JwzOuhldPTcfHRdRx3CNf8zh+/eestrvUi6p56KPJJcHzzv5su
	 5B0kdUBYGr5MDW8tw5A5Y0vxTYCwBdQgfYDaUoDICRjVmRPWTlAPgN8lmYNcnTQOQh
	 gpfzBToV8fObA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 064EC61266;
	Wed,  9 Dec 2026 23:51:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AED8A317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 23:51:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC68340AFB
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 23:51:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HEC8quiIrPIc for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 23:51:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A45AC40AFA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A45AC40AFA
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 23:51:21 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 4BAA22C8231A;
 Thu, 10 Dec 2026 00:51:19 +0100 (CET)
Message-ID: <f18a41d1-a0dc-4ebf-8b8d-b50fe8ae3e62@bubu1.eu>
Date: Thu, 10 Dec 2026 00:51:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
References: <20261209181131.2983654-1-fiona.klute@gmx.de>
Content-Language: en-US
In-Reply-To: <20261209181131.2983654-1-fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/tpm2-tss: select
 BR2_PACKAGE_OPENSSL for FAPI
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 19:11, Fiona Klute via buildroot wrote:
> Commit d817e34fd835b0a228d3bf7e4339bb40f68eb507 ("package/tpm2-{tss,
> tools}: fix Kconfig logic for OpenSSL and mbedtls") introduced a
> config warning:
> 
> package/libcurl/Config.in:1:error: recursive dependency detected!
> package/libcurl/Config.in:1:	symbol BR2_PACKAGE_LIBCURL is selected by BR2_PACKAGE_TPM2_TSS_FAPI
> package/tpm2-tss/Config.in:37:	symbol BR2_PACKAGE_TPM2_TSS_FAPI depends on BR2_PACKAGE_OPENSSL
> package/openssl/Config.in:15:	symbol BR2_PACKAGE_OPENSSL is selected by BR2_PACKAGE_LIBCURL
> 
> As tpm2-tss can now be selected with BR2_PACKAGE_OPENSSL=y and
> BR2_PACKAGE_MBEDTLS=y the simple solution is to select
> BR2_PACKAGE_OPENSSL for BR2_PACKAGE_TPM2_TSS_FAPI instead of "depends
> on". The "select BR2_PACKAGE_OPENSSL_FORCE_LIBOPENSSL if
> BR2_PACKAGE_OPENSSL" of the main package option will then apply as
> well.
> 
> Fixes: d817e34fd835b0a228d3bf7e4339bb40f68eb507 ("package/tpm2-{tss, tools}: fix Kconfig logic for OpenSSL and mbedtls")
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
> Sorry I missed this problem when applying
> d817e34fd835b0a228d3bf7e4339bb40f68eb507!

Oops. But also: what the hell? Kconfig cycles are weird... selects are 
evaluated backwards for this? (I struggle to see this as a dependency 
cycle ... but I guess this is how kconfig works under the hood.)
> 
> There's one thing I don't fully understand here: the "symbol
> BR2_PACKAGE_OPENSSL is selected by BR2_PACKAGE_LIBCURL" warning. I do
> not see any "select BR2_PACKAGE_OPENSSL" in package/libcurl, only a
> "depends on" for BR2_PACKAGE_LIBCURL_OPENSSL.

This is even weirder. Apparently this comes from
package/netsurf/Config.in
   select BR2_PACKAGE_OPENSSL if BR2_PACKAGE_LIBCURL

And because of this 'if curl' the curl symbol influences the openssl 
symbol, so libcurl is in the kconfig reverse dependencies of openssl. 
And because this isn't confusing enough it gets printed as 
BR2_PACKAGE_OPENSSL is selected by BR2_PACKAGE_LIBCURL.

If you remove the "if libcurl" part there's another cycle which looks 
like this:
    TPM2_TSS_FAPI depends on OPENSSL
    OPENSSL is selected by LIBPAM_PKCS11
    LIBPAM_PKCS11 depends on LINUX_PAM
    LINUX_PAM is selected by UTIL_LINUX_CHFN_CHSH
    UTIL_LINUX_CHFN_CHSH depends on UTIL_LINUX
    UTIL_LINUX is selected by TPM2_TSS_FAPI

Which is a bit clearer, except the LIBPAM_PKCS11 depends on LINUX_PAM is 
actually a "if LINUX_PAM -> source "package/libpam-pkcs11/Config.in" and 
the same for the util linux suboption.

Anyway, your fix is the only viable option here anyway but I wanted to 
understand what's going on.

Applied to master, thanks for fixing :).
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
