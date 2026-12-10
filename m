Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B885C606A682
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MfNs/A/a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E37E560B3C;
	Thu, 10 Dec 2026 17:01:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7NzZ8a-RilvZ; Thu, 10 Dec 2026 17:01:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9AAE160B13
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796922106;
	b=DHNIeVoq0j1JXaSbUMSxywjVG0go1Ngxxodv3q9IWNqvjyK7yCoTDQ4WiSx5p4PsGUJW
	 HO9Hq6KaFOiXS1Oa5eFKESKOIfSHD1z8q2Iby6KOiA7WTEK+lmF3011f7QViziFxzeB5w
	 r3jX0SD5M04JY9XUfV4yKvS58svlG6Et+314KqxOWYvkDsRzYE5ObJ7ut1sN0Q8V2DcWt
	 z7u9CQ4GTiNbIl45o87H3+6A387ZmRYFMUmBP/w1dHiZLa+N58aJCjPq0KQ6Z1SuoX9bs
	 YFtSwPauGr6O1enhm9jXXMhMts2wlHuYvr9MdyvZ37iXJnIo3zKB1OGKg/5opHXt28w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796922106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:In-Reply-To:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=6NoX5Z4QnKoprbzdFnR/lXcxt5fbL1WMtGHbRasf33w=;
	b=IPX/qlxWgBGV0qyENYSZMg5qwUlG7DQyPpYvFNZwwzH8Wxw6KoBkDNLq9SJlXwGB913z
	 qVkSUw2MFLd0WmKQNIJDam2rsuZuUgzuhtnscZplLUl2Y5CQVxpcKU45XA+0w3jrIMShY
	 qUcRyWSCYp3Ps2vXZVfutt6v7ojirZqBcPpMEp3i8nuGKCmgFfjaH4O62+4WvfM2wf/q8
	 smqgCnnfSN+dXhVLw6wWUmVBLoprFSs3qHb4IaTJ3lCZvLV5jZDCMLcyBDGoPg4l6a6NI
	 EuMXe7TdlRjZT/x6KUTHFNOyYVJ/4T3XHOhoeiddgte3KUzP7eryEX9N4AaRlHDk29A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796922106;
	bh=6NoX5Z4QnKoprbzdFnR/lXcxt5fbL1WMtGHbRasf33w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MfNs/A/apwbzLGpZZzqH2FpcN5xey/TLkdUTyhO12CDqhWdystS+EzxZF18O1n/lf
	 y6+nwOSkXJDfkCCH8152T5H87cAZ30nqzwncPNox8ggTN3CebxrHmpTiHeKzeav1Nt
	 DNKUwVJ0QMi+N/E2xi+nTCKst/b5ByqYzeDdwUeBS5PyDK2cYjKZ1/1rimtXJ0zIzs
	 wxyJ4uIWxTKQD269IqnIkauQejO2wSF4wOJVp0+sw1TApi94FPKX20DEtWLK52Je7K
	 wC4he34fgokyDmK2dkU+GER+pezxFMGjGf3ko+ypTsYudWm2kh9rdGoAQwYoRApWtG
	 F1m7D80gXjg0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9AAE160B13;
	Thu, 10 Dec 2026 17:01:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 43F90478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:01:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2953740149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:01:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cSKjey9MUTGb for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:01:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4EE61400D8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=bastien.curutchet@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4EE61400D8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:01:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D8D2F1A1A13;
 Thu, 10 Dec 2026 17:01:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AD5B960861;
 Thu, 10 Dec 2026 17:01:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5D9BD11ED130D; Thu, 10 Dec 2026 18:01:39 +0100 (CET)
Message-ID: <ff37b6e5-d65d-4604-b78d-e05a4be4d018@bootlin.com>
Date: Thu, 10 Dec 2026 18:01:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Bonnefille <thomas.bonnefille@bootlin.com>, buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>, Fiona Klute <fiona.klute@gmx.de>
References: <20261210-rasdaemon-bump-v2-1-95c1f3b72fed@bootlin.com>
 <DNH3XBOMDOKE.3BATYVDQE96A6@bootlin.com>
Content-Language: en-US
In-Reply-To: <DNH3XBOMDOKE.3BATYVDQE96A6@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/rasdaemon: bump version to 1.0.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Bastien Curutchet via buildroot <buildroot@buildroot.org>
Reply-To: Bastien Curutchet <bastien.curutchet@bootlin.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On 12/10/26 3:03 PM, Thomas Bonnefille wrote:
> Hello,
> 
> On Thu Dec 10, 2026 at 1:50 PM CET, Bastien Curutchet wrote:
>> A new release is available, in it:
>> ...
>> - remove the SQLite fix patch.
> 
> You forgot to remove the SQLite patch in your commit so the build fails
> with :
> ```
> Applying 0001-rasdaemon-fix-build-when-sqlite-isn-t-enabled.patch using patch:
> can't find file to patch at input line 27
> Perhaps you used the wrong -p or --strip option?
> The text leading up to this was:
> ...
> ```
> 
You're right, silly me. I'll respin tomorrow, thanks.


Best regards,
Bastien
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
