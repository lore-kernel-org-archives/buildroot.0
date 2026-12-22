Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6537B606A336
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 23:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RmhoMM11;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eESnNUbF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41FA160A3F;
	Tue, 22 Dec 2026 23:05:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KUwQ5GHkGhV3; Tue, 22 Dec 2026 23:05:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 591F160A46
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980716;
	b=F1bU++TrXslAdg+ZNqx9r3BfAip4o6teAQjO+S0FzE649TfFhWioAD2NpLATsZ7LrHu1
	 0MsaldSktmKkfQ8nIa9YHphRNe538Mp0L4A5LO3XnwjKUp+s2EdQq2/MS/78hueC80RP4
	 ST/TP7JWEvwn1ovWjMPB8LaSh/VlVMaO7mB4WbrWtmCMo8sm3QHuaZUaW/x8QGnVeI8Tg
	 IVZqfHAn6keVCgbdU8z/rfh7CyxuUqmym0UYfemMQpBAt2c5GXJeXQNxTxVhtiJbu6b9R
	 6Zi+MY3eZcJGBo21MaWL8vubYk+RV+D2ErYzXWi2CUfPbwPkVuGn+oekzf37OgJkilA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980716;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=e96Rq0iocjdeMZynIJ0MWf9FWnrFytEgVYTKEkTy8sI=;
	b=ckgP+NjCj14QKTICGExtvJUJBxU2jmwwltyCpab5aucxwEArtRCEP5iMAcTK+V4cGRSJ
	 tg4b5U+hxGvJWb8efwgTtAz2+y1S1+qIXd23VkAb6dbtjmtYe9tN5FuslB11Tca6Rjk4k
	 daINo9UYRg1DSrKnqQ1oFSlrvw6CA+o6NHDzlWEaX8wKKQpCBlgLVXusWl4angRH9sSFP
	 uoWeMHYEOCYTshH6krBDsfxYz/G57oRPU+FmSLoLNYzw0KG/KezIZL2hkNGvPCLbYkp+4
	 Kg8pE5eQFKwx8dDN647x2yDKbB9LSXAyjwCLxCqVpWrpz7A8xNK/zZ2xhqLx+n/x4dg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eESnNUbF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980716;
	bh=e96Rq0iocjdeMZynIJ0MWf9FWnrFytEgVYTKEkTy8sI=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RmhoMM11fWvAi/Lo5NB2drgqr2UTUSCG0uJysjwADZAwkhVgULcESDaeEqNtxiemG
	 QOg+AQ5dZZg5tdkoMl262qSOdLhNtdw7U7Eml1U7wJnqI7tcxrvfb9xCzl3Q+BUiZY
	 WOzNBqvMl8fptcMf/3LHsgfhClMWixZ3UKtOpkS9Pg11vEk4C5P6DQR9189jrAGvJk
	 HnUAieBKej8StQCYkJHU3HIVb/9dx0l+/x24tInUcVFOUzRbC2OnYO1xyC7b7P0KuT
	 SO0eLODkNM+5wT/CFmQ8vS/n7f4N71Dv4SO//8GFrOw/IQWJUl6QZm7NrVSc4Fy/EH
	 jT6uNF8Lbn+TQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 591F160A46;
	Tue, 22 Dec 2026 23:05:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CA508352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:05:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BC26160A46
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:05:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DOf0MxMh-eAe for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 23:05:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 115B160A3F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=eESnNUbF
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 115B160A3F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 23:05:10 +0000 (UTC)
Received: from [192.168.1.4] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id g8uqxSGufW4Wdg8uqxf6fE; Wed, 23 Dec 2026 00:05:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980708; bh=XXIrKM9FkZiWT5/iskqUFR2KjrKWyuDH2tFxXxG9vAc=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=eESnNUbF89ibOZJ+t23gnLKM2U2iBP5vWzqdLpfBWJgp3SjrWJE5TJonHgCDriOpY
 VWRfS8DTElUFGNuZYQejlpwuC7GhXv/+ox+DLFmEF8zNpSibG3JCBX4MLX6GISOBt7
 Xstskkl7jEaoQBYJ0wVuNSBlE0GpWYoRrcj6mgmA9n2018OGGt1DBFGfm0Goe8ik4O
 dHIT9+pVt2QVpTYp+7UIx4K0g1gCJbBZtHeD0cOBFpzgwjtKUr8oLX0l7ozPRru5tD
 Ul8tlSbTf34pwL0iORfkjkULgZTXVSjuPvjAl8j/4x+6EPyVS+m1lchpLvraCWED/8
 qf8Xm9vqjMI4Q==
Message-ID: <d756cf77-6fdd-4b21-8541-69e54fd4b985@benettiengineering.com>
Date: Wed, 23 Dec 2026 00:05:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
References: <20261218204824.1256579-1-giulio.benetti@benettiengineering.com>
 <ayr7Ue3dwhsrZnNU@windsurf>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <ayr7Ue3dwhsrZnNU@windsurf>
X-CMAE-Envelope: MS4xfPaWMzTgbrnacvXjNY7lqi4vjpxcEnJoH58gyEqnNG/6X6x7CXzQ5pJcQHGDFII4uq/X9RBY1y0Dq0GU/WZ+obA3KepqKuG35NLmBrpPjFgbHdu9HtjV
 IB+FDqrJ79hYs3ot4LvIMXM4raAQxKwKNW2AZrbACXQYlKyFEd0bqjmLXGVuodu41ATmgXlg+Os93dQZ0NCXJb/v0H7zXZ09Utfv+5a6XGOBlZK9zwbuxIsa
 Emoo9EiN/as3/I9kX94gyw==
Subject: Re: [Buildroot] [PATCH 0/4] package/{libnvme,
 nvme}: bump to 1.17/2.17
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 23:37, Thomas Petazzoni wrote:
> On Fri, Dec 18, 2026 at 09:48:20PM +0100, Giulio Benetti wrote:
> 
>> Giulio Benetti (4):
>>    package/libnvme: bump to version 1.17
>>    package/nvme: bump to version 2.17
>>    DEVELOPERS: add Giulio Benetti for package/nvme
>>    package/nvme: fix license to GPL-2.0-only
> 
> Series applied, but I've brought PATCH 4/4 at the beginning of the
> series, as it's a fix (fixes should always come before version
> bumps). 

I see, yes,

> Also, I've done a bit of research to extend the commit message
> for PATCH 4/4 to indicate which Buildroot commit probably introduced
> the issue, so that our LTS maintainers have some information. For all
> fixes, make sure to always indicate the commit that introduced the
> regression.

I've missed it on this patch since I'm adding the offending commit on 
trailer Fixes:

Thanks for reviewing!

Best regards
Giulio Benetti
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
