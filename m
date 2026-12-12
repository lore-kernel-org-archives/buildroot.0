Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F5D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gNdEEhtC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BBvwBr0M
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCF7B606FA;
	Sat, 12 Dec 2026 18:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cmQZTW9bfMxU; Sat, 12 Dec 2026 18:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E09B06064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797099480;
	b=bDnvc9TbjJQwxShdM25nyYVh2cp4Ris9M2XJBp2I8ThbotiWqc+1nVvlHlEwxrgr3u3g
	 ShYMDdVGnCQM2rsXSHuUR/EzVTs2FCcDmPFoSr6B5q+GVOe7hOXP/4yNWlZqVdZWNylbI
	 Z9bd3q6SpVLQoCIgbgp74ka2NpSYlvgGIhM1w19xGnjiszaSK0gW9aWnjhZW3wAsnV11y
	 5VObxA8g655hAfIbeG1YIHZDupFc+tHBzvH6hXNj1cSZsPfCEow8T9p9aDP9wDWoWPc5P
	 1fkjL72DwLPDcuAAb083b+MDVB0JaSYUoqavsgJcz0JFzvyvgWzNYLkBS/4PqsHCV7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=33MrxeLCES8E9TJKRZQtD7tM+4aE9GkjiMoMxkxrQKo=;
	b=mW3jRwJkqiacpLNfKZyS9NMKmTpnVKrJMh/PXgR/+JYlrp3Zb2czlTaNHb2YrBA4dc0Y
	 i8JUGZiO4E7khNDELr0puaIToMjLsmHGenQLvTR0RnSYe+MSkwCrCeTuj43AhJkMlxy03
	 QBsugUiNNnQ+J8pOhEUNPCGV1jblt6HpVEUl5ESrAZU83v8/iEcXFrQGiqAlGo7pqHtMF
	 kP+wnt+/Jv45Ssks918MxoK6fllhQ926i2mzJFgrhlYYTCXj3vq4R3UMRjxpnosiX184D
	 wsIV3MeFMlbtN47Lq90FZ2IqR8v1QpFsHsfUD7npn7srNqFkRJFRHkXIcKZF4Bmd+Gg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=BBvwBr0M;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797099480;
	bh=33MrxeLCES8E9TJKRZQtD7tM+4aE9GkjiMoMxkxrQKo=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gNdEEhtCcSgpL3Ri45rg90stY8wpMJ5i4nuUktjQlNZEsMCb/FDkyf3G0Fu6yJZNV
	 sLQK58nMZj1xb7vZ/fyieLkCIh8+5eZmXnTaNkBtK00KqYtCnVZ+B/hnL9fS6TzCM2
	 wKUAMt5sOxq47ycaVuVi2F4bDfk8V5YrNh0C6LUNDH2m6JTMuCH1WxFFMe+jZS0Hht
	 CWBGqIdQUR/pHW0jX7dufoX6mcR9GTBqqSC1r6T09Ym/00KQ+ZMhBnG2a/v2uscmas
	 unV7yLo+pT/I97P7x4yttXA5MB089IRcG0SCQWadUOYLIsB1ABQDgyaipJ3kmKpj39
	 NIp2xTOxpJTTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E09B06064A;
	Sat, 12 Dec 2026 18:17:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 32C7A92E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:17:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FD1B6064A
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:17:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3DADlr04LilO for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:17:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BFD2A6061E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=BBvwBr0M
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BFD2A6061E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:17:53 +0000 (UTC)
Received: from [192.168.1.4] ([95.249.253.35]) by Aruba SMTP with ESMTPSA
 id cRfKxpk15PJBKcRfKxcI8y; Sat, 12 Dec 2026 19:17:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797099470; bh=a9u3XNeuE4HTIMpEc50JdI6VnRA0+pIEPtFUmWMjkXs=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=BBvwBr0MnBverRSxfe5reuIusbBcrVgRwFfgVceNxoH0An4J9yYfcy7ZNZgcQ6kW6
 /6QIVskO5d1QS+nixWPSUuOsJfdJO8h17Yjqf8SiD1tmIF6//lZtoJks9fDtw8bQZ5
 Ttu24YGIiaqzw2NsyFJ++lLPCl1uWtAxyUAg7WD5pO0/95iLJ0acMXjxRjkd0k/xZu
 9iW/97thZ7cN2idsVukGfXHfN4FXxpObhTEUTx7RZwXwhN0ch/KNZ0h2TFDm18zkrR
 M7DepMRlRVJsH6JeoPxBCCxO6XLh1Z9BrE+x4g04GMFCxsHtobrKp7q1I0Xgscxo3x
 Ln1aH0gaFxo4A==
Message-ID: <a55463c9-7f0e-4f41-8caa-eaa53336626d@benettiengineering.com>
Date: Sat, 12 Dec 2026 19:17:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>
References: <20261209185428.22225-1-giulio.benetti@benettiengineering.com>
 <ax1gLxEyecvkbywl@waldemar-brodkorb.de>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <ax1gLxEyecvkbywl@waldemar-brodkorb.de>
X-CMAE-Envelope: MS4xfD4Q+g4Egpg+UoAKkK/UQTM0spRlTRiIhPo1J6Fl9tB8FGvX3468tWr21Ufbf+BKMGxhkW9J6xLPdiGj8jNqE72PJDkAXu2U63bzjxgoqw00qNAsPe2Z
 Wj+9s0NpcykyLc0ncMEmEwj/yPIPO3hBN+WqY3VcQrNCEc+6LfLWTo8MkQd5ooamcBztphQ0ZItS0y/dSQrWWqkl91kSllw1AL9RtjLLc6XQzNf7sR8SpXx5
 HR6OMYDUve23Iov1AwY/8hatPWxP+D1dqHTf0YlQ36hUBH7cZUpn2XZQGn2lb95K
Subject: Re: [Buildroot] [PATCH] package/safeclib: fix build with uClibc-ng
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 15:54, Waldemar Brodkorb wrote:
> Hi Giulio,
> 
> Giulio Benetti wrote,
> 
>> uClibc-ng exports isinfl() from libm, but its <math.h> only declares
>> __isinfl(). configure only does a link test for isinfl(), so it sets
>> HAVE_ISINFL and the build fails:
>>
>> str/vsnprintf_s.c:558:24: error: implicit declaration of function 'isinfl'; did you mean 'isinf'? [-Wimplicit-function-declaration]
>> str/vsnprintf_s.c:558:24: error: nested extern declaration of 'isinfl' [-Werror=nested-externs]
>>
>> Force ac_cv_func_isinfl=no with uClibc-ng, so that safeclib uses
>> __builtin_isinfl() instead.
>>
>> Fixes:
>> https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6
> 
> This issue was fixed upstream in uClibc-ng:
> https://github.com/wbx-github/uclibc-ng/commit/4d4a92707e06d769ccd9293591f94278933984ad
Thank you Waldemar, I'm backporting and testing soon upstream patch.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
