Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641C4606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Edw3per5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29BCB40782;
	Fri,  1 Jan 2027 18:32:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TLGI4vLhFUyH; Fri,  1 Jan 2027 18:32:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3A9E04071C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798828372;
	b=eC64SXQv7UCrSxOVTJJAYvw+NuGZ8DFSdxTyx5E2eB20vSSPltdK1dYD4eKjR56egkBd
	 wmKIId6W1xnstd98FF5eZ3cnBlCuL2d/1rYbxQTtQuwwzIgkEd4VnxrUpPhnpMhK3bmFE
	 2mk/45o0IGYN4ySP+iWbEdeZmF1i7QccxilPvIjelzfEdkcHRfJzQFxpLe0ZELGtW1HzX
	 QXkJeqL3ic7Zd9WFTIpOQ3xHQaFpkMSuVjyBuNntUW0+cWKzbWFzBOAUaJA02Cdy06kXJ
	 v6Vmu4V8YzdIhcU7w/ZaMgRUZ3xVFhNVGQY4+tgG4drr8F1FQ8cIBX65CCBxXOp4ToA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798828372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ixz7PQOXiKjemJATX8r2ruBauDM6vEZWJImj40q1Xi8=;
	b=HTuCuBqFYPxlgjFAm0RIsfkigFqWACW0FSNdN9glvXwf9/H+XzOKUNEeoPdjaf/NCP3u
	 UcUFRuQKdUaEhFQu0rMeGb1Lo5KwSimz58Inlcwf69i6SlZd8jzthBTkBXg06fZwdz/Tj
	 +lk9nYvJpAMONauVDCcbr7TeW2BAH2M902KiuMWJmX1HOQWk3GCvcFbiyQars+8inA5GF
	 F2QjuzshZtXyJ56VjK2sma7qY0tKhOmIkhbbd9EXwrEc8oaC5jPsDl6U0k6XEmipFm5am
	 uAGc6sHBKAsT5DkvtJge6knLz9REI0CnZMM9FdpKv6NVOIBL1q1fUI9wQtlRjqffEqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798828372;
	bh=Ixz7PQOXiKjemJATX8r2ruBauDM6vEZWJImj40q1Xi8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Edw3per50Ygnz3ZV43XF6eYTZguvQQ5HHjiP7P7sa0cllCuLKMMSSZvR+amLPF6sb
	 6OvcAKwEZE79434lDNEwYAdhiLlz3pH834AuYTWBB275MsbP/1RrccCgYGzQZD2XNp
	 hUvCncwSjl1oIHl3YRddeZgOGpPojbMP3eBvgTbER9tZ/hKXpzgO3qYkR3zDNXnyDY
	 Z/Pue8Vg20Gs1kTexl3BA/XXjNN8hjjts+FIm0Hv1Bat/hQYAfrn7MypXoRSzRlxbj
	 eXeNS4GmZF9O1f1ZicM6jKvxZTGz2BJ0rdVUWrLWIv6+GD95zEjmkvFgM3v4iHutbB
	 TiJwLfvdk6erw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3A9E04071C;
	Fri,  1 Jan 2027 18:32:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EBFE2960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:32:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D1B36605FA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:32:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xgSHGXONrjqK for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:32:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F32FF605F3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id F32FF605F3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:32:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DD1E54E4051C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:32:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9EA88608D0;
 Fri,  1 Jan 2027 18:32:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5529D11550051; Fri, 01 Jan 2027 19:32:45 +0100 (CET)
Date: Fri, 1 Jan 2027 19:32:44 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Graeme Smecher <gsmecher@threespeedlogic.com>
Message-ID: <azfxSYKnUpBMoYuR@windsurf>
References: <20261210213137.2781882-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210213137.2781882-1-james.hilliard1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-orjson: remove package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:31:35PM -0700, James Hilliard wrote:
> orjson 3.13.0 is affected by vulnerabilities that can allow code
> execution when serializing untrusted data or alter the result of
> parsing untrusted JSON [1]. There is no fixed upstream release.
> 
> No in-tree package depends on python-orjson. Remove it and add a
> legacy option to notify users who need to migrate away from it.
> 
> [1] https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
