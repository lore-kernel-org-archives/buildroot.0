Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6312C606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 15:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bJnqFatE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 396E160622;
	Sun, 13 Dec 2026 15:59:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MWWiJCR9jeQD; Sun, 13 Dec 2026 15:59:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4871360609
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797177598;
	b=B8qs5gy0a1LS5jcTxmLLbLs4tHBcMua8dhk9iJDqpdQ0nYnOQ4dk5FXUhjpXU5U+pVVc
	 ohi19XCUBsA+QqmZcbg+WWMLEz7TR0+WvoNrgluGne4xmG/KoGyN3LLAr+UHF3gZnf4uT
	 9ixDtj8rtpMJBfQjR0UihCGRTnmjhQiFGPFi3HSsbnj9/W+Dzy5F0bMjMA0Hkft9Or/3d
	 im0srBNl394odE+MjqaErO/1aotA7PpDN3YXsWgdRsWxkbe282QVaapFoeVA8pFokuTtq
	 K2mlA457fIFd5F8t5zLZveCHugk1omu2RJ9/2SI2l9/m3EYoxbDS0oiHPhcPWzyBZEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797177598;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=nVKNAOMlc+JQ2+MRdozFQKnbI1zGzqFarUDYqFX1wUU=;
	b=rg0mOuzC1A5jr7nodxK4xzNySBNVLpWipVJfrsc/68BcKfPlNAiSG7kUvnpDX+zH7uxc
	 4DRp7GitPcXzBNzmc7MSFZO/c7/+gY7aXO9en2DPYJwN9McLPB8qsn2MpTZVrDd4QtDD8
	 JbaEogYLX8+PA3HcLykz5kkd96CNtAStqPAmbDCQssqRvO6w4jluyYPMm8kZaT8rIvfeF
	 oBnEW8XA/mnZZG3O8Ud1Xyle9Zn/nFA4TBC1CBKltOHLYPU9346t94Utk+Gtz+dQEy0yX
	 vcPcKW+CyW1AnSjpPCPd4vGouY2qouTQ+/6PCI9aYhBI62nwYoag/SEzdA96uqpibnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797177598;
	bh=nVKNAOMlc+JQ2+MRdozFQKnbI1zGzqFarUDYqFX1wUU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bJnqFatEmidVIKixv+7+5p2fbU5ys+eukA0IMrjrEuoWTZ3+ZXwBztj3gPj7ClJUU
	 zYQrdnXRHQ5r14v2HdMOMW7N05A2KK7quv5tWs1qMR8pdRWm3nnQiXgiM0zpVePjV6
	 WJlt0+LOe6q3+0tKKq7oQcYbf3nys26AFF4AENDOOqFCIUJahQL2INr9OqTntqswwB
	 90Ja32C/WnC6KQ9F6LtzEvGBInuwmOnBR4VAKVyq231xzZbP+qPAX71xpNiFXOepTP
	 NAXRr0zFj8TEOcK2ljHYmow1G2zkgm+rVYsW4Xy58czGzIoMZ2w+n8dtEMmW82Mjls
	 hEPFKDFxYfw2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4871360609;
	Sun, 13 Dec 2026 15:59:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 98F80372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 15:59:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B39760609
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 15:59:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ian6oq7KgG7O for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 15:59:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1E4C605F9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A1E4C605F9
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 15:59:55 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 9EAAD2C85402;
 Sun, 13 Dec 2026 16:59:53 +0100 (CET)
Message-ID: <8404609e-09b3-4503-8e0d-79c03a8d9f9a@bubu1.eu>
Date: Sun, 13 Dec 2026 16:59:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20260810113154.1955756-1-chakrabortyshubham66@gmail.com>
 <20261019093840.104537-1-chakrabortyshubham66@gmail.com>
 <20261019093840.104537-3-chakrabortyshubham66@gmail.com>
Content-Language: en-US
In-Reply-To: <20261019093840.104537-3-chakrabortyshubham66@gmail.com>
Subject: Re: [Buildroot] [PATCH v3 2/2] package/tcl: bump to version 9.0.3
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 10/19/26 11:38, Shubham Chakraborty wrote:
> Bump the version of tcl to 9.0.3. This is a major version upgrade
> from 8.6 to 9.0 series.

I've applied this now, thanks! I have some suggestions here for followups.

> 
[...]
>   package/tcl/tcl.hash | 2 +-
>   package/tcl/tcl.mk   | 9 +++++++--
>   2 files changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/package/tcl/tcl.hash b/package/tcl/tcl.hash
> index d67a7c4e74..b5f401e83d 100644
> --- a/package/tcl/tcl.hash
> +++ b/package/tcl/tcl.hash
> @@ -1,3 +1,3 @@
>   # Locally calculated
> -sha256  861e159753f2e2fbd6ec1484103715b0be56be3357522b858d3cbb5f893ffef1  tcl8.6.15-src.tar.gz
> +sha256  2537ba0c86112c8c953f7c09d33f134dd45c0fb3a71f2d7f7691fd301d2c33a6  tcl9.0.3-src.tar.gz
>   sha256  c0a69a2bfd757361ec7e6143973b103c90409316b49e9c88db26ad6388e79f16  license.terms

I noticed that there's more license files of bundled components that we 
should list in TCL_LICENSE_FILES and hash file here.
itcl, thread and tdbc each carry another (different) license.terms file 
and they are all installed into the target.

And libtommath/LICENSE is actually also used currently, but I suggest 
using the copy packaged in buildroot below.


> diff --git a/package/tcl/tcl.mk b/package/tcl/tcl.mk
> index 0cd242a2e9..bb85f57c13 100644
> --- a/package/tcl/tcl.mk
> +++ b/package/tcl/tcl.mk
> @@ -4,8 +4,8 @@
>   #
>   ################################################################################
>   
> -TCL_VERSION_MAJOR = 8.6
> -TCL_VERSION = $(TCL_VERSION_MAJOR).15
> +TCL_VERSION_MAJOR = 9.0
> +TCL_VERSION = $(TCL_VERSION_MAJOR).3
>   TCL_SOURCE = tcl$(TCL_VERSION)-src.tar.gz
>   TCL_SITE = http://downloads.sourceforge.net/project/tcl/Tcl/$(TCL_VERSION)

You switched tcllib to https, can you do that here as well?

>   TCL_LICENSE = TCL
> @@ -73,10 +73,15 @@ define TCL_REMOVE_EXTRA
>   endef
>   TCL_POST_INSTALL_TARGET_HOOKS += TCL_REMOVE_EXTRA
>   
> +TCL_MAKE_OPTS = TCLSH="$(HOST_DIR)/bin/tclsh$(TCL_VERSION_MAJOR)"
> +
>   TCL_DEPENDENCIES = $(if $(BR2_PACKAGE_SQLITE),sqlite) \
>   	$(if $(BR2_PACKAGE_MARIADB),mariadb) \
>   	$(if $(BR2_PACKAGE_POSTGRESQL),postgresql) \
> +	host-tcl \
>   	zlib
>   
> +HOST_TCL_DEPENDENCIES = host-zlib

tcl 9.0 allows using a system libtommath dependency and actually 
defaults to that if it's available.

I think we should use that for both host and target tcl versions. For 
the host version the libtommath package would need to gain a host 
version first.

> +
>   $(eval $(autotools-package))
>   $(eval $(host-autotools-package))

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
