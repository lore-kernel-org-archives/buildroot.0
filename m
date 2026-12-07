Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88326606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 20:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T/vrjhdV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IvNzfoy8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5CAD2605F1;
	Mon,  7 Dec 2026 20:19:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNUGF24HoUie; Mon,  7 Dec 2026 20:19:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D779F605E9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796674744;
	b=RHQfnynT9+GD2MURZ/xUYWpD+c1TbjXwo93WaoPUIexj511ZBipiH0LWdPON4wyo48Yl
	 8y63ZDZpakpHsSl9SRDZM8ZMTltlvDhHpe11YCZaTo8fP8/61ZAMX5ywFh0ue5dzKmaOM
	 3eWfAMb7F2CwrA7imhLS101X9g3QSxkN32kXdOnULynhxnE6Rpn+Pdw0V9508edq5XIqf
	 QoMj3kGkoQnL7iY+xpZJ4bKs2AdHX2Tqz5rVFv9i87vd+obTIs8ArkB22o+Y9ID6HAmIV
	 4esKhTlkPZ00C1C8ix+B43Im8pJ62T1LCZ7BndhY+SSCN9ezc03SkeFt0WVWnh+d9rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796674744;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=qnVbI+ZQcaILwOsSY+CCV5wk/e39N4MuGBZb4d4O2sg=;
	b=iSi8oiowJEo1kkIVAzE9VubAmYIaIK9OLKvFnf2l7a2vp1rvOvXOJHI3VTb2RC9JE8v6
	 h9yynzN3BOhxDR67OM3SwRW1Bd1T9Bn5/c02h+qZdwnfltRwI4364cp88fN0kH7FdWErZ
	 fIK1ycJdGEAjvJC0ZpUOnEshEcoJBZx89ENGi7I7x1PKJRIEDf544eaedgrgiGK9T9e9H
	 yvMQMXpsGSZDnlpeo654i25F0VYw8Ms3gvIZb5e3FOBXgMxUHxaYtvIsccHOL/ie70vIi
	 km+IALDwJCKWoZmYqmFZ1do0gGYLqea8MuRNLAIdsVpSWo2L8Cg/r9oEqVUd3QpT3LA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796674743;
	bh=qnVbI+ZQcaILwOsSY+CCV5wk/e39N4MuGBZb4d4O2sg=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=T/vrjhdVzocRmODhxXw7m8Fyc45yQnxc4rzmy/ldVVpGZfrJJ8hZgy/+cLESw2lg3
	 m4gy4wSEQpzwHEF+wQn9yTDaUpKFowCSXgDoAgrXsyUwWRZtK//lcFgsFQ9IGBPVeS
	 ZV2vN17fXu492+wOyStiHhLI7HLLl+I7NNPI3CX+xnYgWzog2tzIW/u1HZYx56u5VU
	 jB3eJpVbcvyqgVmim5IfqUSkuOYMaurT/YJmiVvsF02pck99cwrgXCrfCu2H+moZta
	 vaMiUXdJ5CpushWiidWjpT2r4YECIxAFONEX2W7a68ZhWc0jp8MGodK5XM8FyDGbUp
	 JsCo0YkZ3wrPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D779F605E9;
	Mon,  7 Dec 2026 20:19:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DCF072FF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:19:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C2E1D80E2D
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:19:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pD-ui04PgAEP for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 20:19:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C388E80E2F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IvNzfoy8
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C388E80E2F
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:18:58 +0000 (UTC)
Received: from [192.168.50.196] ([82.90.245.77]) by Aruba SMTP with ESMTPSA
 id afAlx3XboTDqGafAmxITFT; Mon, 07 Dec 2026 21:18:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796674736; bh=2uu6fE6q2YlcweM9I/7mMJe0xGGIjfuBzOgftD4Fv6k=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=IvNzfoy8I50KVIdpSLKULyI/akxw0GYkJZCV0uj86dnw3rdLTELDp12sWDlx+wOqn
 +QF3ldo19NHKRnW7PqM7W2iwpQcCWVTp2qTsgRX3eAqUnbaktfK5+I4cUa8ZP5JxAL
 FsbaQsr6VDd6wzyoKacdd51lKlxVsrRz8CxUvFxp9rkE0UGDK37PbSMVXwozNij7ik
 Eo8yke64ZIMtJYLF/2DU6+Rdotdbku5AV3ojic2evJwDTjJxGPYwAgPIMNTDV7TkOK
 JtnLFxILKEVDE5/FG5oMGFRqEiMxJLzTOxRTM8M40rF72ovjmD3mAmiYZ+khaj2YfG
 ouWUQ7xFUL+5g==
Message-ID: <84917cea-9915-49b9-9c38-eb83c95f23ec@benettiengineering.com>
Date: Mon, 7 Dec 2026 21:18:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, Bernd Kuhls <bernd@kuhls.net>,
 buildroot@buildroot.org
Cc: Eugene Tarassov <eugene@largest.net>, Norbert Lange <nolange79@gmail.com>
References: <20260222105630.549807-1-bernd@kuhls.net>
 <c1c98a10-7a3d-4d6a-b7c6-317f3c3bc805@bubu1.eu>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <c1c98a10-7a3d-4d6a-b7c6-317f3c3bc805@bubu1.eu>
X-CMAE-Envelope: MS4xfIxPjcBgAfwE23+Vg+MFau+0pK+kMkhlTGvaS+/rx7lZUQ2mxlYUKl0wiC9uNf8c3OJfVG2bftg6Mhv88y51DtNckhqVkU2gtOA3TFvVqu9Olbh4cAGR
 Q+MAbfw2N1kYBMAYAVoUYWRi/rIANfeMXaCn6oK476SdrSYN+tsU6syLmeFLdiBofp7xg9KIaOsc2/YGxCaYw1uyH8oizb1GtksoaAaCt2MZjGQZTdFyoNkw
 FJlTwmIfBd/qPrNALu320VEgJWATMYgBSkOmWcl5SX4tsHwtdaNSeOyX0GS9O7/+c/u2Yq4vNwV9p1NW0+HBbr13lRwsnR/9Rccp5UhACjA=
Subject: Re: [Buildroot] [PATCH 1/3] package/tcf-agent: rename patch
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marcus,

On 12/6/26 4:55 PM, Marcus Hoffmann wrote:
> Hi Bernd, Giulio,
> 
> On 2/22/26 11:56, Bernd Kuhls wrote:
>> Buildroot commit 408352207c18084c331b23aa739cde98cd52d000 added
>> 0001-fix-uClibc-ng-compile.patch while another patch numbered 0001
>> already existed.
>> Rename the patch former for proper numbering of patches.
>>
>> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
>> ---
> This fell through the cracks during the patchwork migration. It was 
> marked as superseeded in the old patchwork. Possibly because a newer 
> patch that bumped to 1.11.0 existed at the time but was later marked as 
> "changes requested" by Thomas.
> 
> Anyway, now that I've dug this out:
> Series applied to master, thanks!
> 
> (Updating the package is still outstanding, if somebody wants to take 
> that?)
I'm dealing with it ;-)

Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
