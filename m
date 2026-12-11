Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C51606A327
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 01:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gCebmpbD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 628D880D5C;
	Fri, 11 Dec 2026 01:07:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XhmDNYioN3fg; Fri, 11 Dec 2026 01:07:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E6A680D47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796951233;
	b=tWu+q81rxPc2oxJAT18z8sfOEFQ+FjPBZ1VmDvcjUXXi2yng6+Q6dS/VljlFVnUbpf9s
	 tpeF0EO7pRQbBbPR/wW3c8b6e9N6XFs3i6FbJvXq8KhAuA5PZxRihf7PwASHR8/NLXMPZ
	 kBoGgot9PCFeC+LwXRZ+Fcg2DKwUZR9mwsMGFJxJDkFzW7rZtqq4d1CTa5bBiUbLj/qqd
	 zByaPmLL13JarvNI0f2j/Pp95M/JAjNgRiUTvuRPCw8Q0fA9F+7l/VZObbl3vMQgKHeUq
	 SJSb6HTmxe8LOyFQ5MQYVj0ZLl7Jqjj8USDhncKh70EtNfm1KG+PUahQCVByxUmcDFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796951233;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=D6bLjXWSDaGdHoTqcA8/Kabd5DGM5Gxa/Mvm95rUOXg=;
	b=qQAGux5U1m5s5GOE6TtILCaKWZryESWow4h5eWt9viIJdWFWaWx708G4p46ETdGIJM0P
	 wrKuS/1IPWp62hO/tQKiq+7Mj98OUNA4reWmZsW9Jm7lnkxqbWBh9NKVLEQKK79oGkOo0
	 HXO2AH55ANJTBN0D8a6DBVbVbwaxDd0Cr2XE6OEmphBQWdew84CB7C+oFVUODQTjg2zD7
	 NMl/mUNEfcutJiMKeO4xfQAeOeZu07BJhAKnDDWN21sgUv7T60QnaIzJJ+liSSMv1C9cm
	 xhKuHxSkNgUT1n4ECVBOx4aPGW0bX+qLdlmDaLV40nQBwjFsBE0KuAybrczb4SC3GrA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796951233;
	bh=D6bLjXWSDaGdHoTqcA8/Kabd5DGM5Gxa/Mvm95rUOXg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gCebmpbDSbSaHCh9WbWEPwtRIIBs8ounWyFjVMnoZXd/dERzm5u51+OiSQDBQ6+ke
	 RmBBoEq02ji2FQGQsMQbziaCfClADUNm+q9wPnJzFpAuBAO26k6SdmX4y58U1T+wAq
	 7995uJS4CXH9/cdB9YP3xBoRMvKINsbjNTgmvADddPC2QNJ694ukZqL+LMuNwwSmPC
	 y92rgoF15PJyt8Eb+3qtk7zGU7wpFoJGytzxktyvz2i7RFuxWFZR0JMOBJJMrN5QFH
	 PTRfc5sO1PtMalQrp7LCzdEozOlw+W8mt7JqYKTx9l4xs+6dK72UnKxLR61/9H3FaL
	 dDrWPex04WAcA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E6A680D47;
	Fri, 11 Dec 2026 01:07:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CC12D3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 01:07:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E36C40149
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 01:07:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YsRkJBm3kK8e for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 01:07:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E19040074
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E19040074
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 01:07:08 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 4927A2C85103;
 Fri, 11 Dec 2026 02:07:06 +0100 (CET)
Message-ID: <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
Date: Fri, 11 Dec 2026 02:07:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Cc: Graeme Smecher <gsmecher@threespeedlogic.com>
References: <20261210213137.2781882-1-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261210213137.2781882-1-james.hilliard1@gmail.com>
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
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

thanks for sending this. I'm currently unsure about the approach we 
should take.

On 12/10/26 22:31, James Hilliard wrote:
> orjson 3.13.0 is affected by vulnerabilities that can allow code
> execution when serializing untrusted data or alter the result of
> parsing untrusted JSON [1]. There is no fixed upstream release.
> 
> No in-tree package depends on python-orjson. Remove it and add a
> legacy option to notify users who need to migrate away from it.
> 
> [1] https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/
> 
I wish they'd have just released a patchset against orjson that fixes 
all the vulnerabilities they found. Would have been waaay easier for the 
whole distro world to deal with this. Their metorjson fork is I guess 
the only viable solution for pypi users, but in it's current state is 
too messy to quickly extract the commits that fix the security issues.

So, yes ideally we could just ship a fixed orjson release until people 
can migrate off of it, that would in general be a lot easier and 
user-friendly than removing the package and forceing a hasty migration.

Do you plan to submit meteorjson to buildroot?

I'll think about this again tomorrow. Let's see what has happened around 
this by then.

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
