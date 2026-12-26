Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3B7606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lax+AoVx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LraQUR08
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D4B7810E4;
	Sat, 26 Dec 2026 14:09:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XN7JGkDDvE_R; Sat, 26 Dec 2026 14:09:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 91C99810DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294148;
	b=Sb4N7/uvmzce/jj+3jQnFqKHJvl+JYcwz0lputqfE6zdX0up35SGELC8R8Q3GxgRkYMG
	 xBTLpXNfNd7fzKCc6Be/8uaDMju5IQfofsw6b6zLB3hWEO61Mkxh7UIk+ow3Vlx7x551P
	 /rtdyQNlNJfEklHcTdjmkj4EZNqxX8hzM6p0rSzAXqGtCp2Cw7pdzT9YEjtOKnBEPsmoo
	 wgq7XwxSg3cZgNYy7uE1g+sWc7rjjhdx+W0Alb2paDqlI4F0HalGLQWbpWpMWj0I7RRZT
	 P0QLUBghQlTF/ucgxm7XZz91l+Ymr6xskuR+YZ+mOwnjQb6oqQbXeWZH7O6csdyCyhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294148;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=68mUegXoU364XJm2FJ8o+/jI3SrMMJHkKnCQkZzui1E=;
	b=hVBvMSA/iIwVPM+qiof5ozA1L3WljZLfV5JV04+CnFEegvqrAdQdEhNHAW1mlen0qdy3
	 0DVVNjkU7BFZm0kCp0qrSHqOrGVJQ5tF3PgI5Hk1+2Bwp5DdzUB91XGo8zRX9I+MUw7vw
	 ZSW0/M2dQMdW6pwD33HrDAxtMDkMFnWAqx33n62P7mGBEit+vJXWaeTt0EhuzbRF+Z2Dl
	 3E0MujWJvCG6uKQLC9kd4EHCiURBAcmB20ckl+pOYKWjbMRqXSEMFJKsfEDeqzr5OZ5Bc
	 Tr+YQTO7T6BAVFBtqcgfb/ckkMfgXwRG1IPUBw3e/aybnsLd60XQb9apofBZUDjQWkg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294148;
	bh=68mUegXoU364XJm2FJ8o+/jI3SrMMJHkKnCQkZzui1E=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lax+AoVxaa011jRAyrqCAUkUcH/nyVFfTqLoPtVtzMrt04KCI4BZHCOxBsBHw01kT
	 StkcYEG7aWp9u7elCgOPn6c8ndMXwzsPWHfRSdozboxse8vvk16xdwB2+xJmIiQDD9
	 /PGQDub/W3aGpQtXDyzgt3tf6oOqzoabW/suYBKXW6bG1WC0JreTKqbOl3LPBFBI0D
	 hs2DbdOzATiyto8ln3TzPN2Pbegq4xvVsDKmnlhJ5pybNYBSBOc5DQLzhQXUcsjqCd
	 Kp6pwedUjiezHVKCe7UnfuCqcFI77gcxXgyRfgWto67iisfr+ovwW6YBrygz2l4Ytm
	 9WsPf8gRz/cCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91C99810DC;
	Sat, 26 Dec 2026 14:09:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 453212A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3745F40642
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OfOFGhIuMZ3z for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:09:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6239B40B08
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LraQUR08
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6239B40B08
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:03 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSSCxFVxFbYILhSSExh2kz; Sat, 26 Dec 2026 15:09:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294142; bh=etJbvUdieKVb4lTzvb1z9EEN39FqdxpNZITFmd+uSe0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=LraQUR08wigMlEqsgOLHKsPHFgjmycSfrCeIvwuj+Ysxzke0dLkPoa0Fc5/ZrBno3
 TPgFIw2dhFYYhP4e+nqPnTZzEmm19QplXuA4MkC0Ptncd8S+1nJoulm5ugqWz+wGLn
 tCIpvFn7PX56mU71QZ+G21DX6E9DsPJjOjnySEuoaGfT5RD+nsrQoAf+G0uIfpH1HD
 yCoyv4gfVqhRhOj2ajd/RdepD/F9YX+lsSkP9OKZOmba3/vhVZcVj3rChL3oAXOb8L
 WatekCzFlN5wpZsXtvoc8tjI7eylkUN9vZm+yQU9Ia8HsSaq3RBNvDHAcqnV7Gh77b
 5V6utFaTGcq0A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, romain.naour@gmail.com,
 thomas.petazzoni@bootlin.com
In-Reply-To: <20261108182519.2825196-1-yegorslists@googlemail.com>
References: <20261108182519.2825196-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 15:09:02 +0100
Message-ID: <179829414212.3279625.17682915625218814480@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNfdhFC/tOb85OCMpbJaRgdPsy/79+7hgwlOxsd0UA8NZBIZQLpzEU/Q/FMlKG58USszyOt8ghm3g1zXIy9j2MFEqg7T1PZ9P/cebV309JOn+q+m/iyv
 lHxzDCPAh7afjepiJAmJoTV/iL2JeQK/CtFa1bKhFtZ60DZXDzzdd761XVVVR1lZe3qoJLQMUv48sMLylitvO2AP4AxKEZ/Xa+hcHoagaaE+Gs+sImNLJ88S
 pToNWhkC6Cy2nwB8YwefieUcwKIiMr3tEhcSBnDPLi+P4FDE0GcFLyzg9YEnL4UxpjZYRfzmJr4iaZGIouUJeW+pm+U+Ura+wMfwCq/SQS23biA7uAr4NsDy
 0pu19/Nc
Subject: Re: [Buildroot] [PATCH] support/scripts/gen-bootlin-toolchains:
 powerpc toolchains are not soft-float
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +        'conditions': ['BR2_powerpc', 'BR2_powerpc_440fp', '!BR2_POWERPC_SOFT_FLOAT'],

I compared the Bootlin choices for powerpc_440fp. Before this change the
glibc bleeding-edge toolchain was selected with and without soft float.
With the patch the hard-float choice disappears when
BR2_POWERPC_SOFT_FLOAT=y and is still selected when it is off. I checked
generated Kconfig selections only, without compiling PowerPC code.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
