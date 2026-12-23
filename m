Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6415B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=H3XNRRJz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=i7uMFcOF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 36E4F40B7D;
	Wed, 23 Dec 2026 22:58:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rZnDakXu7Dts; Wed, 23 Dec 2026 22:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E8C7A40BF3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066707;
	b=nKpPZgJWo4n1ifbAEDrF2pA6AaHtPshf5r4cFdxiWUM7h0lt5fVzFKkHmdMDbfDRI6n4
	 2yNazre1pkomA75KMTIZ9YZh46gHOhqFhbG0dCqpdrjbyb/7tXOwD+TICUY1ou1VFeLGr
	 fzK0rW0+sxduVwYevf8gJxCKgEg1stB5WC3aHTFua4//4I6kuzBOa00ka47CyHtLiDtmE
	 63WQKaz5H+03RyJ2AxkwG0U4pZklHqs+OyjfRf7F0CMuBtSgHihlzXMy37IzyuzAtSaPq
	 Qj+OySNSu6HFLoK7UJiETe+Vo+2Z3boCjkkY3AZmy3UWwJscr57PWCtciZ2+OxfDZbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066707;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0U3EXtPogVauSZwCPZFBX/EJomFBl+FbRUmihcekKhY=;
	b=V2rk0OhJKB+hUJlfYBHJ+B+ts1Sf/ZNHuRa+tcGuggBGJvY7TxoHuI08FxivJg8mB3t3
	 owtM+rNL9EvhXFcufcdYQXUSV9WR+64OJHr1/2lFSpbnz1u6kMESTeMU/q2mynshHHBKP
	 1/OmJ0bnmJ7dMTZzltSsznPlOXBu6rWXKnbrC6f6/RT3uXEnfOlDZtqH1VYMuhEPgUTjJ
	 kNheHtCcdfq9F3UfyTAgN470wqlwTPU08JEOt0x2NL8tbBirorx4qQFYzjycJ2bgsF3jd
	 TIgR00In/KPfR7Dc3nZ93QdzuevZlX9IyrEPChJUmcocT7heQau9I4Y1bEoJ/I3lEvg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066707;
	bh=0U3EXtPogVauSZwCPZFBX/EJomFBl+FbRUmihcekKhY=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H3XNRRJzv4+2n4jlbJlYdhKELeJgH9GbKU+n9DaDizSrDXNQUiyRmEdo3YYtPz4hY
	 nWmF1MVFKVX7HBYu31pV94afZVHuSvLiAYV9yvYMpaMXUL0XKAQZ8Wdy9Z+dgTN8aP
	 FROmzbM21VLA+ZIOTQ1I531ebipfInqfsEdypvVD0rNFtWahXSYssMH5/AeWsdtJmi
	 8LrYulm/kN+BXwFFZ4jVDaTk/jWBMwTO6mQub0h6QJyWIax4QvQMfJU3E4AQJoiPqK
	 jOB+YPPozNial94dDYs4r65sRGkDIS8StfFHqnBnwIKrBhxgzOxUHdF3UilBPu5lIM
	 oQCpLCohRPXoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8C7A40BF3;
	Wed, 23 Dec 2026 22:58:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 02BC66C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0068C40149
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hudYS7Z1MAcD for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2D37B40124
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=i7uMFcOF
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2D37B40124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:22 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHpxShn6FSE1gVHqxPweZ; Wed, 23 Dec 2026 23:58:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066702; bh=CB5I+5iQJzEYIuOjnNtODwKG9CuWlBqLPOKAmucu7sE=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=i7uMFcOFOHKu6GlGiPSA5VFcX8zpPxNriu0/UBQK7Duk4mrWv4IS+PRRYuo5qv/Xf
 uqTf6uzs+2I4mKNjne2fde5fWqU4Lf/XsFwyi4Pn4R0PgXy2hXeOwWnnjeADAUmgl6
 MJAa5MkxOcRIT8ZGLLqDkQN5omWl2W0ve9h4/K9Cd7Qc0rjtNzS2P3d/CQuaY537DP
 xR1F+LmAXJEd/SIempNCVnqTan1NVhSPrA4uiidXM7Al12v7D5z8OdLGEJD/zMxSSr
 ZKMAJQMgLIYWOgjutsOSGXP/Sn1jdsUVX3X5lxj6vEDuOhXS0iJ0NYQy41tU3B1IeU
 sBvXqFFd1TUdQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Charlie Jenkins <charlie@rivosinc.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250410-improve_merge_config-v1-3-13805f34defd@rivosinc.com>
References: <20250410-improve_merge_config-v1-0-13805f34defd@rivosinc.com>
 <20250410-improve_merge_config-v1-3-13805f34defd@rivosinc.com>
Message-ID: <179806670277.962175.245527955439777782@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHfir0aUCvcY9kuv8C+kS1R0OHyEpTfcvVYzKCcfKL+AnZsZ7jF0bnGSLb++iSbfcnO+7dvrzankT7Q03pIM9QEdIPuEfznpo/r1GAB70ZuI5qqBy0fX
 8vxjPXqV7yf7vcBjj842MiR+lB5ZsCqr5kn9ImwTzW1dtHJWAShhRkpPYoRCmXiXeYBoHJZU3XPw5r1JRgGJGdZC9rtEuzkx/QYfkSNyo3FGFJWDbCnKayp6
 0sCBMCb3abS9umJ3UUlFrxOWpUqanF8oV4vZUm10hBY=
Subject: Re: [Buildroot] [PATCH 3/3] support/kconfig: Add option to fail
 merge_config.sh on invalid configs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Charlie,

> +if [ "$FAIL_ON_INCORRECT_CONFIG" = "true" ]; then
> +	clean_up $incorrect_configs

I ran the merge against master with CONFIG_=BR2_ and BR2_UNKNOWN_TEST=y
in the input. Both runs reported the missing symbol. The default
invocation returned 0 and adding -f returned 1, preserving the existing
behavior for callers that do not opt in.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
