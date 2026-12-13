Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1F5606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 18:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ISZdMPwB
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1EF2640689;
	Sun, 13 Dec 2026 18:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7hc07BWcFPAG; Sun, 13 Dec 2026 18:30:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B09B24066C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797186620;
	b=n0LsESU2X+3cIIzCQbDsUIZPRiRr8C5tFqrxVvLp+wC3fihiAsbRmu9918Qumbd4sPsZ
	 fzuQez6Ig8RaBc/4261HJxxZna60QAm7HZANyL+7Y0prLsmOFvy3D9TfNAa93HZLJWW9d
	 Yzqor1DIlKrLPDhYCJgSAOuImJ9/pb99NXsZ3z1uRoqkBgjIpEw1d9iXlyr+rrB33MhGW
	 Xn0QyED0pN0XjDq21Yydrnny9mYayt+j4Glc+hGS5nGcu5sR5HO1lALfdcMSENUYszxAZ
	 p06WbNxYbuG1YiMThvyG35oARaJJPVwBm10sxjkvp6s+SDhbuYVzr88IJ4Pn9nC1UHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797186620;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=uOqpfI2YhWE03jZWciCQqmCIRPkXEi1xRlXoYdP9ZQg=;
	b=rgq0pK3NSvpL13tvPEwWOh0IzpqFyKZeJTQOSCahnL/VKQdUExMo733yj4zpKFyUULCr
	 4dBBeFIakvziJvDbkb8H7Efj/dePdGfpSxFLcAnJ7FD+AVmDimjsqBqKPXJ+kSBkbogok
	 5yrB9ABkHgNGzG4H8JJrv0C9zZ0EBcHm6TIOI70rfLQsRa0gfwv0eRz6pJaU0M6uaxUFP
	 w8ar/evPHWjrkPXvojw39C9U8HnO8RslRGXHzMgw1ZGmkPUTX1BlQVmYfi30Y6GedpK/2
	 kppiM5a/Jn/oVaCuROpgMGHlBcFvwWmK6/yZq2jpKPAEaI+8vLxa785qieyVRFHfyPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797186620;
	bh=uOqpfI2YhWE03jZWciCQqmCIRPkXEi1xRlXoYdP9ZQg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ISZdMPwBV8z2wJ6ezufwdYm+yteabgSIRsOJAV4gxaYub14KIxBfyY1w7dCdSbh2O
	 LHu6oDnrT5zP+d9VGMAAGdIDhAONQ9TW+e/L6FL4Z1xomizrBxfAfnEDNoxDQQHBa3
	 m+RwqUcBJAv/mTjIx23rkAGsXeUppFOcFq4KIPHOKQroqrJlSFc+QEQbBd7+aGC54m
	 syKFZTFuv2fus/7IUsLES9WATrDJD3t9q0hZbHgmuVg6m0NRh2dhJOrRgBJj30Dcic
	 jgt5L/hFzOAjESgAi7V5ms73VFbOnoTirjcf2gH6cRkLVv17q8fzOQoh8Q4y9v2qWz
	 XljwzontzA26w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B09B24066C;
	Sun, 13 Dec 2026 18:30:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9585025E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:30:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7BEB160618
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:30:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s5C0BsDwfSxx for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 18:30:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21169605F5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21169605F5
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 18:30:16 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id AEFB219F574;
 Sun, 13 Dec 2026 19:30:12 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 19:30:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 19:30:12 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210171035.2548147-1-james.hilliard1@gmail.com>
References: <20261210171035.2548147-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <28c8015b9f7ac5409f438eb40846543a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2] package/python-versioneer: bump to
 version 0.30
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 18:10, James Hilliard wrote:
> python-constantly pins versioneer[toml]==0.29 in its pyproject.toml.
> Skip the build dependency check for python-constantly, which also 
> builds
> with 0.30 and generates the same package version.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
