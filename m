Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C2C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UR9+Dxdw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3980F40B95;
	Wed, 23 Dec 2026 20:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fqUQabufOi0j; Wed, 23 Dec 2026 20:23:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 36D9640AB7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798057426;
	b=KpMQqwM3gZ6YYKHXqiNHR6oh8dn/Iu15KbMR9DKBBy9ziC8LF47GE2ae0MyrCgu066T5
	 1olpdPBEwcUrKvzPhycUc+RcoqhIiPWsyRypACEV4STfZRdQIwSMyL/xgIpHl2x8y0oJ8
	 u13xewZ3zaS1riLg0qLi0ijOSSSxtNI3+SjgRYtdtUBgdODn9V4h++IfzL+d1dOdtql9G
	 te2AhHlnNb9J6h2DGi0J48PZkAMQsQQafIQQun3JAEJtBq8cTC8gcZRge+1j66ZTU0ulA
	 LxvRiVCJMMAh8c5ip0TCMik7Nbu6u5IYwD/8yRtCNnIxVrR3SLpxQhUPPbbQQQ1mwQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798057426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=28MIq9RARABIKl+gugDVfyNvYdb6ANsgOi5JkRwqq0c=;
	b=FqKUi91dns2il0OTWCY2evy1vRVae+8xGqdWFPxmJ9DKAJkSa1FbHSoeVwSBWhYD/bO2
	 JMfpLEWyCQFuK6ozgKVJsbdSo01ZRBZ+OcuygWPHFrHZy0FR+bMOxwuPZLwEXcPzzys5J
	 IS8xaaAsqAZr0fWtdwErLQQAw3fFys5whAD0P72FVfBfHFIdQLclrWayIRlr4X7mtlREI
	 fl2oeNmRx+eB06L8q31je72r1Rtx89c00z/LK34Jh9hEO2AKiEml3sCJC2Z868UQytTJH
	 eDSyCT8m8XVrMs5t2az7ADqX++zcm1JSVX3n/LaooiwVvbkgENCrFUNahVd45lrZF9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798057426;
	bh=28MIq9RARABIKl+gugDVfyNvYdb6ANsgOi5JkRwqq0c=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UR9+DxdwNNgwxnshGJDy/TyINwMdHHrKiWxB8FHp/Hv1PJXGRpuU6k9y6A3bQh00/
	 bDCcoVhESKJ8Tlhd+QivPXWSNurk3VFUlPjqGqgDjN6rBAzT2ZCok4dJzd5SotP0Sj
	 3+THD+JepvE09rEfjEC0PWJzrhWyZeD0O8IEsgrWRYjcaoRZrPwfUpFHCNnxB4aMVJ
	 M7uYxlZNZgsI2s6K1NR2ZKHgbKis3Jy0DguXVv1YfTQhWnHOe6+AxqpgQOoc2thwnG
	 Y/SZ5sMIL5gV1ysCSO1ilIP1GelgMMdAxBuUAXCmd/xILMIs3lfezc+eZrgXxg/xr5
	 XAfdefTXu5Cdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36D9640AB7;
	Wed, 23 Dec 2026 20:23:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 969A4389
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:23:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 94361810BE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:23:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TvD0DLMocXdJ for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 858DE810BD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 858DE810BD
 for <buildroot@busybox.net>; Wed, 23 Dec 2026 20:23:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 17B0C5FFC0;
 Wed, 23 Dec 2026 21:23:40 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 21:23:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 21:23:40 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net
In-Reply-To: <20261221091714.179629-1-francois.perrad.86@gmail.com>
References: <20261221091714.179629-1-francois.perrad.86@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d842d2dcf2e1785e889818357adede06@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/lua-lsdbus: bump to version 1.0.0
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

On 21/12/2026 10:17, Francois Perrad wrote:
> now depends on luaexpat instead of mxml
> 
> Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
