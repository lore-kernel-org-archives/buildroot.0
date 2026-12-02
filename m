Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4D5606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 15:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AAvXHFlN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F5ED6078F;
	Wed,  2 Dec 2026 15:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id di6FxoNNmqfi; Wed,  2 Dec 2026 15:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A9C116069C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796224279;
	b=MvUQtHUjXyQ9PBkjUwuj5pRS3buXkGYsToXauD5cikYu1dr2CiVAc9exkIgH/hTK78nM
	 JgzzL3iJs/zYQnQxotXlmQd3jzWsGYLXGhcBacwAMkIXQxruemvQGkZASeVq+Q98K+Vmx
	 uv4nU6FjFLUnXudeEWNVY2D/N8q0yYcX0j2VbmfNn/nq+4WVHNJHKyCm6itD86jtYVf/+
	 sIZuMaw9bxlZWCYrkiTMEtmW5nnUImMbrahh+EYkwyPu+hgFdNQJJcBYsLjciarYi5N8L
	 N+gaN1wL1K5NavrV1f4R3suEVfY/v+yr3sQVX4A/2ddAVAeKgaZ1ftNm9oRf7F3oJUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=IgmixVpa5vv8D//N3vZ7SiViM+I/EDEso/jLUnPT1YE=;
	b=JwYyorposiFusFv/3Ua84cH+EpPSf8TZuYHCt0l7lClOCcfZT4Q5BPk4sYAu8NknSuXu
	 UjPPkdMT+6V2u56VeIpFVZgLQEa25Hl5Co06am+VnDeLr610VI2dJlg7Jr9f2qt9uKDxH
	 1NVR0aTHLXc0p6k3LEcQU30BwFQ/bQChJKBpM0oGDyMvsZMa1g9PP45LpcsyCZR4YpgoO
	 /YpcMFZ2EY2vOEZmdsx8GybB7LY89s0Ir1zOmImLegmzA4SYubwmunR1EwMQlDA+APcsk
	 eokcsOcNjdrCvY+L+yZrXPUYyQyGxXEESg4q7KQ7cqgzPOPRFfMd+wkJ4vlDn1hFyHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796224279;
	bh=IgmixVpa5vv8D//N3vZ7SiViM+I/EDEso/jLUnPT1YE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AAvXHFlNMrkQJ4PaBnWZrqRJB2+qVP7OeauRvWOHiW59dQwueBtaRa0pwxWmnGPRE
	 xftIIYplSOtm7Yy7QnGclqlKkr7xUnZ94Kg5NF8fVfVuRJXSLePAKDEC9ZSaH/b3xt
	 sX8mh2hSkLVUuGWxgl/K0jFHpWWbEFqLDn6TaQBRWch8qXWpuGEpSgiB/5efNI+eV5
	 CoVbuB1x3PhBnxmbmWKYJ9lg3VSD74c3JDpnnWaAArygujStzfaxxz3aL0DMrPIQuy
	 MG5CaxUMlH8OB2+/0mn6xEUdoJ2bsFicWOvkNXxykc9eOiKuRW68EqXIpEXTkbbL6q
	 dMOcX6R3Yx4ZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A9C116069C;
	Wed,  2 Dec 2026 15:11:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC34E3D9
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:11:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B2730406B8
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ni3a9YwFrksU for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 15:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CC109406B2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CC109406B2
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:11:14 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id F2ECA2C8261C;
 Wed, 02 Dec 2026 16:11:11 +0100 (CET)
Message-ID: <3aa68ff2-88d7-44b0-bc99-e2ceeb91c6ff@bubu1.eu>
Date: Wed, 2 Dec 2026 16:11:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Cc: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
References: <20261201002025.1461003-6-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201002025.1461003-6-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-markdown: bump to version
 3.11.4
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 01:20, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Pushed to master as a security bump, thanks! (Fixes multiple DoS attacks 
via quadratic time rendering: 
https://github.com/Python-Markdown/markdown/releases/tag/3.11.4)

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
