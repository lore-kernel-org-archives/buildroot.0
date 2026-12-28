Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4654C606A683
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F4E1CP1B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1911C80AD6;
	Mon, 28 Dec 2026 09:33:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EeS9BGMob767; Mon, 28 Dec 2026 09:33:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 45D4680AE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450418;
	b=icchV51MGUhMHgl5p3wuS+NINjndZZKJBLSucSRHr+S/6dkMJ5xM1tSaC/0mQjWWUHa4
	 NsIb0PAg/pyH8BJ8ArJ3gImbzux5UnG8aKVYQireMA6ystY5ON/PEIqtSzviQOwgUwNfd
	 TlXi2djlga+houx5tRcPuUcuD3QC9HGi6ie0MPDuUpg9q8eprIzmZ753FAnI5vYXjFZVS
	 8MYZnGuPbuL4TSg7yIwx6pTyw6zvCgd5OMG3RvWehL9nKYxIUzAol+Exu4AyrFWDt6DL/
	 nkzZhbC7fHvMPyucgsPmBpvc59YIVSGh0S9YLwD8vdyuXUOmYVpWis17Optx1CpCxTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=O9DvbgZoUoa9zGOUDhaKO9o1bKnss8vf1G+TgkbO1o8=;
	b=s+RSs1P/sFfe2RnZBrGg7JjfkAP2mCBtOVAC3WHhkytCuLIUSGTsGSllXuWxLr2Y7EqW
	 KbklMuFRh+412dPIUeU6XWCCTXU7y3PFAvHZL9fInAI2g5E8FElNGXPcQpId6a2C/MV7U
	 S2Ykxzu1UczKA8am7BQoS1+csiMa+u9nFjctTUBlslD1HcIU/9c+0QEU1wBY9t1toBYDJ
	 uOszvOogxFxTl/IWys7PaYsZXmMzuTkkdYhU0dnGHHVIkE29ztyxA9afeJZVTq2daiB50
	 9AgBMssLNuXePxNUrcY73WfwXRwzZF+zWca658XpVrL3o3upgH5UhFB+h+P1TCZAZaA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450418;
	bh=O9DvbgZoUoa9zGOUDhaKO9o1bKnss8vf1G+TgkbO1o8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F4E1CP1BKYsc6CWrOFzV8vCdLjBwYautiUVOIOLWMgs+dHX0X64xS7Y+Trz148Ste
	 hLmXsvikGC9+jdYxFNoeGoVAdKiP85v2uWmt2g2AVr3Bne7IwJs1tqiFY0OLHfXyMr
	 +HijY/t+QW4tmpUiqqscWm56STN7fEwkr0y802zM05Blb39elxV+xa2w30RfJ9I1mF
	 o9pBGfABbJr3ldqEeOOmVu42+mprAmDzQs/Uo608ik1xXZMBJPFIJfhgcofckjo8+b
	 qq1xlI8VWFKs1q43UCEPPnfq/IG8WnIo4hXI5QZMLc562JRObgvJlRgiuVE0/fHGJP
	 sgPjFlVLBDJDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 45D4680AE7;
	Mon, 28 Dec 2026 09:33:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B3BE2A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:33:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4818B40462
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:33:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 69fdrrLRUj56 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:33:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3FBD540401
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FBD540401
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:33:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8F4AB4E41AFF
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:33:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5266F60776;
 Mon, 28 Dec 2026 09:33:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 28C3011550070; Mon, 28 Dec 2026 10:33:32 +0100 (CET)
Date: Mon, 28 Dec 2026 10:33:31 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <azIsfWC8rnw7g0o-@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-9-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-9-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 09/10] package/lua-cqueues: avoid using host
 Lua headers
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:36:03PM +0100, Giulio Benetti wrote:
> The luapath script probes pkg-config before the include directory passed
> via prefix.

I've read this sentence 10 times, but it still doesn't make sense to
me.

> +# Do not let luapath pick up host Lua headers via pkg-config. Both
> +# Lua and LuaJIT install lua.h in the compiler's default include path.

Doesn't make sense to me: it's a target package, so there should be
Buildroot's pkg-config in $(HOST_DIR)/bin, and $(TARGET_MAKE_ENV)
ansures that $(HOST_DIR)/bin is in the PATH before /usr/bin, so
Buildroot's pkg-config should be picked up.

Instead the solution:

-LUA_CQUEUES_DEPENDENCIES = luainterpreter openssl host-m4
+LUA_CQUEUES_DEPENDENCIES = luainterpreter openssl host-m4 host-pkgconf

?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
